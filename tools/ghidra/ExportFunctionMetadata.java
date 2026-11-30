// Export Ghidra function spans and incoming references for a raw 68000 overlay.
// The input image is never rewritten; the headless project is created read-only.

import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.address.AddressRange;
import ghidra.program.model.address.AddressRangeIterator;
import ghidra.program.model.address.AddressSetView;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.FunctionIterator;
import ghidra.program.model.listing.FunctionManager;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.listing.InstructionIterator;
import ghidra.program.model.listing.Program;
import ghidra.program.model.mem.Memory;
import ghidra.program.model.mem.MemoryAccessException;
import ghidra.program.model.mem.MemoryBlock;
import ghidra.program.model.symbol.Reference;
import ghidra.program.model.symbol.ReferenceIterator;
import ghidra.program.model.symbol.ReferenceManager;
import ghidra.program.model.symbol.RefType;
import ghidra.util.exception.CancelledException;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;

public class ExportFunctionMetadata extends GhidraScript {

    private static final String PROCESSOR = "68000:BE:32:default";

    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        if (args.length < 3) {
            throw new IllegalArgumentException(
                "expected <report-directory> <image-base-hex> <code-start-file-offset-hex>");
        }

        Path reportDirectory = Paths.get(args[0]);
        long imageBaseValue = parseHex(args[1]);
        long codeStartFileOffset = parseHex(args[2]);
        Address imageBase = currentProgram.getAddressFactory().getDefaultAddressSpace()
            .getAddress(imageBaseValue);
        Memory memory = currentProgram.getMemory();
        MemoryBlock imageBlock = memory.getBlock(imageBase);
        if (imageBlock == null || imageBlock.getStart().getOffset() != imageBaseValue) {
            throw new IllegalStateException("raw image block does not begin at its configured base");
        }
        long fileLengthLong = imageBlock.getSize();
        if (fileLengthLong <= 0 || fileLengthLong > Integer.MAX_VALUE) {
            throw new IllegalStateException("raw image length is outside supported range: " + fileLengthLong);
        }
        int fileLength = (int) fileLengthLong;
        if (codeStartFileOffset < 0 || codeStartFileOffset >= fileLength) {
            throw new IllegalArgumentException("code-start offset is outside the imported image");
        }

        // A raw BinaryLoader image has no program header from which Ghidra can
        // infer an entry point. Seed the copy destination (or Sub-CPU file root)
        // and ask Ghidra's normal analyzers to follow reachable control flow.
        Address seed = imageBase.add(codeStartFileOffset);
        if (currentProgram.getListing().getInstructionAt(seed) == null) {
            disassemble(seed);
        }
        if (currentProgram.getFunctionManager().getFunctionAt(seed) == null &&
                currentProgram.getListing().getInstructionAt(seed) != null) {
            createFunction(seed, null);
        }
        analyzeAll(currentProgram);

        byte[] imageBytes = new byte[fileLength];
        int readCount = memory.getBytes(imageBase, imageBytes);
        if (readCount != fileLength) {
            throw new IllegalStateException("could not read the complete imported image");
        }
        String imageSha256 = sha256(imageBytes);

        // Raw overlays have no relocation metadata for Ghidra to resolve. Find
        // bounded runs of in-image 32-bit pointers, then seed any undecoded
        // target for which the 68000 disassembler accepts an instruction.
        Map<Long, List<Long>> tableOffsetsByTarget = findPointerTableTargets(
            imageBytes, imageBaseValue, codeStartFileOffset);
        seedPointerTableFunctions(tableOffsetsByTarget, imageBaseValue);
        analyzeAll(currentProgram);

        FunctionManager functionManager = currentProgram.getFunctionManager();
        List<Function> functions = new ArrayList<Function>();
        FunctionIterator functionIterator = functionManager.getFunctions(true);
        while (functionIterator.hasNext()) {
            monitor.checkCancelled();
            Function function = functionIterator.next();
            long entryOffset = function.getEntryPoint().getOffset() - imageBaseValue;
            if (entryOffset < codeStartFileOffset || entryOffset >= fileLength) {
                continue;
            }
            AddressSetView body = function.getBody();
            Address bodyMin = body.getMinAddress();
            Address bodyMax = body.getMaxAddress();
            if (bodyMin == null || bodyMax == null || !memory.contains(bodyMin) || !memory.contains(bodyMax)) {
                continue;
            }
            long start = function.getEntryPoint().getOffset() - imageBaseValue;
            long end = bodyMax.getOffset() - imageBaseValue + 1;
            if (start < codeStartFileOffset || end <= start || end > fileLength) {
                continue;
            }
            functions.add(function);
        }
        Collections.sort(functions, new Comparator<Function>() {
            @Override
            public int compare(Function left, Function right) {
                return left.getEntryPoint().compareTo(right.getEntryPoint());
            }
        });

        StringBuilder output = new StringBuilder(64 * 1024);
        output.append("{\n");
        field(output, "schema_version", "2", true, 1);
        field(output, "file", quote(currentProgram.getName()), true, 1);
        field(output, "processor", quote(PROCESSOR), true, 1);
        field(output, "ghidra_version", quote(getGhidraVersion()), true, 1);
        field(output, "image_base", quote(hexAddress(imageBaseValue)), true, 1);
        field(output, "code_start_file_offset", Long.toString(codeStartFileOffset), true, 1);
        field(output, "file_length", Integer.toString(fileLength), true, 1);
        field(output, "input_sha256", quote(imageSha256), true, 1);
        output.append("  \"functions\": [");
        if (!functions.isEmpty()) {
            output.append('\n');
        }
        for (int index = 0; index < functions.size(); index++) {
            monitor.checkCancelled();
            if (index > 0) {
                output.append(",\n");
            }
            appendFunction(output, functions.get(index), imageBaseValue, fileLength,
                codeStartFileOffset, tableOffsetsByTarget.get(functions.get(index).getEntryPoint().getOffset() - imageBaseValue),
                functionManager);
        }
        if (!functions.isEmpty()) {
            output.append('\n');
        }
        output.append("  ]\n}\n");

        Files.createDirectories(reportDirectory);
        String safeName = currentProgram.getName().replaceAll("[^A-Za-z0-9_.-]", "_");
        Path reportPath = reportDirectory.resolve(safeName + ".json");
        Files.write(reportPath, output.toString().getBytes(StandardCharsets.UTF_8));
        println("GHIDRA_FUNCTIONS file=" + currentProgram.getName() +
            " count=" + functions.size() + " report=" + reportPath);
    }

    private void appendFunction(StringBuilder output, Function function, long imageBase,
            int fileLength, long codeStart, List<Long> tableOffsets,
            FunctionManager functionManager) throws MemoryAccessException, CancelledException {
        Address entry = function.getEntryPoint();
        AddressSetView body = function.getBody();
        long fileStart = entry.getOffset() - imageBase;
        long bodyStart = body.getMinAddress().getOffset() - imageBase;
        long fileEnd = body.getMaxAddress().getOffset() - imageBase + 1;
        long bodyAddressCount = body.getNumAddresses();
        long bodyInstructionCount = 0;
        InstructionIterator bodyInstructions = currentProgram.getListing().getInstructions(body, true);
        while (bodyInstructions.hasNext()) {
            monitor.checkCancelled();
            bodyInstructions.next();
            bodyInstructionCount++;
        }

        List<String> xrefs = new ArrayList<String>();
        List<String> tableEvidence = new ArrayList<String>();
        boolean switchOrJumpTable = tableOffsets != null && !tableOffsets.isEmpty();
        ReferenceManager referenceManager = currentProgram.getReferenceManager();
        ReferenceIterator references = referenceManager.getReferencesTo(entry);
        int incomingCount = 0;
        while (references.hasNext()) {
            monitor.checkCancelled();
            Reference reference = references.next();
            incomingCount++;
            Address source = reference.getFromAddress();
            RefType type = reference.getReferenceType();
            boolean computed = type.isComputed();
            boolean jump = type.isJump();
            boolean call = type.isCall();
            if (computed && (jump || call)) {
                switchOrJumpTable = true;
                tableEvidence.add("computed_" + type.toString().toLowerCase() + "@" + hexAddress(source.getOffset()));
            }
            Function caller = functionManager.getFunctionContaining(source);
            Instruction instruction = currentProgram.getListing().getInstructionAt(source);
            long sourceFileOffset = source.getOffset() - imageBase;
            StringBuilder item = new StringBuilder();
            item.append("{\"source_address\":").append(quote(hexAddress(source.getOffset())));
            if (sourceFileOffset >= codeStart && sourceFileOffset < fileLength) {
                item.append(",\"source_file_offset\":").append(sourceFileOffset);
            }
            else {
                item.append(",\"source_file_offset\":null");
            }
            item.append(",\"caller_function_entry_address\":")
                .append(caller == null ? "null" : quote(hexAddress(caller.getEntryPoint().getOffset())))
                .append(",\"reference_type\":").append(quote(type.toString()))
                .append(",\"is_call\":").append(call)
                .append(",\"is_jump\":").append(jump)
                .append(",\"is_computed\":").append(computed)
                .append(",\"instruction\":")
                .append(instruction == null ? "null" : quote(instruction.toString()))
                .append('}');
            xrefs.add(item.toString());
        }
        if (tableOffsets != null) {
            for (Long offset : tableOffsets) {
                tableEvidence.add("pointer_table_file_offset=" + hexOffset(offset.longValue()));
            }
        }
        Collections.sort(xrefs);
        Collections.sort(tableEvidence);

        output.append("    {\n");
        field(output, "file_start", Long.toString(fileStart), true, 3);
        field(output, "file_end", Long.toString(fileEnd), true, 3);
        field(output, "file_start_hex", quote(hexOffset(fileStart)), true, 3);
        field(output, "file_end_hex", quote(hexOffset(fileEnd)), true, 3);
        field(output, "entry_file_offset", Long.toString(fileStart), true, 3);
        field(output, "entry_address", quote(hexAddress(entry.getOffset())), true, 3);
        field(output, "function_name", quote(function.getName()), true, 3);
        field(output, "is_thunk", Boolean.toString(function.isThunk()), true, 3);
        field(output, "body_file_start", Long.toString(bodyStart), true, 3);
        field(output, "body_address_count", Long.toString(bodyAddressCount), true, 3);
        field(output, "body_instruction_count", Long.toString(bodyInstructionCount), true, 3);
        field(output, "incoming_xref_count", Integer.toString(incomingCount), true, 3);
        field(output, "reached_via_switch_or_jump_table", Boolean.toString(switchOrJumpTable), true, 3);
        output.append("      \"body_ranges\": [");
        appendBodyRanges(output, body, imageBase, fileStart, codeStart, fileLength);
        output.append("],\n      \"switch_or_jump_table_evidence\": [");
        appendStrings(output, tableEvidence);
        output.append("],\n      \"callers\": [");
        appendRawStrings(output, xrefs);
        output.append("]\n    }");
    }

    private void appendBodyRanges(StringBuilder output, AddressSetView body,
            long imageBase, long entryOffset, long codeStart, int fileLength) throws CancelledException {
        AddressRangeIterator ranges = body.getAddressRanges(true);
        boolean first = true;
        boolean entryFound = false;
        while (ranges.hasNext()) {
            monitor.checkCancelled();
            AddressRange range = ranges.next();
            long start = range.getMinAddress().getOffset() - imageBase;
            long end = range.getMaxAddress().getOffset() - imageBase + 1;
            if (start < codeStart || (start & 1) != 0 || (end & 1) != 0 ||
                    start >= end || end > fileLength) {
                throw new IllegalStateException("function body range is outside imported image: [" +
                    start + "," + end + ")");
            }
            if (start <= entryOffset && entryOffset < end) {
                entryFound = true;
            }
            if (!first) {
                output.append(',');
            }
            first = false;
            output.append("{\"file_start\":").append(start)
                .append(",\"file_end\":").append(end).append('}');
        }
        if (first) {
            throw new IllegalStateException("function has an empty body address set");
        }
        if (!entryFound) {
            throw new IllegalStateException("function entry is outside its body address ranges");
        }
    }

    private void seedPointerTableFunctions(Map<Long, List<Long>> tableOffsetsByTarget,
            long imageBase) throws CancelledException {
        FunctionManager functionManager = currentProgram.getFunctionManager();
        for (Long offset : tableOffsetsByTarget.keySet()) {
            monitor.checkCancelled();
            Address target = currentProgram.getAddressFactory().getDefaultAddressSpace()
                .getAddress(imageBase + offset.longValue());
            if (functionManager.getFunctionAt(target) != null ||
                    functionManager.getFunctionContaining(target) != null) {
                continue;
            }
            if (currentProgram.getListing().getInstructionAt(target) == null) {
                try {
                    disassemble(target);
                }
                catch (Exception exception) {
                    // A pointer run can contain data. Only successful
                    // instruction decoding is allowed to seed a function.
                }
            }
            if (currentProgram.getListing().getInstructionAt(target) != null) {
                try {
                    createFunction(target, null);
                }
                catch (Exception exception) {
                    // Overlapping or otherwise invalid entries are left for
                    // the queue's independent CFG and boundary review.
                }
            }
        }
    }

    private Map<Long, List<Long>> findPointerTableTargets(byte[] bytes, long imageBase,
            long codeStartFileOffset) {
        Map<Long, List<Long>> output = new HashMap<Long, List<Long>>();
        long imageEnd = imageBase + bytes.length;
        long addressLimit = imageBase == 0x00FF0000L ? 0x01000000L : 0x00014000L;
        imageEnd = Math.min(imageEnd, addressLimit);
        for (int alignment : new int[] { 0, 2 }) {
            List<long[]> run = new ArrayList<long[]>();
            Set<Long> distinct = new HashSet<Long>();
            for (int offset = alignment; offset + 4 <= bytes.length; offset += 4) {
                long value = ((bytes[offset] & 0xffL) << 24) |
                    ((bytes[offset + 1] & 0xffL) << 16) |
                    ((bytes[offset + 2] & 0xffL) << 8) |
                    (bytes[offset + 3] & 0xffL);
                if (value >= imageBase && value < imageEnd &&
                        value - imageBase >= codeStartFileOffset &&
                        ((value - imageBase) & 1L) == 0) {
                    run.add(new long[] { offset, value - imageBase });
                    distinct.add(Long.valueOf(value));
                }
                else {
                    markPointerTableRun(run, distinct, output);
                    run.clear();
                    distinct.clear();
                }
            }
            markPointerTableRun(run, distinct, output);
        }
        return output;
    }

    private void markPointerTableRun(List<long[]> run, Set<Long> distinct,
            Map<Long, List<Long>> output) {
        if (run.size() < 4 || distinct.size() < 4) {
            return;
        }
        for (long[] entry : run) {
            Long target = Long.valueOf(entry[1]);
            List<Long> offsets = output.get(target);
            if (offsets == null) {
                offsets = new ArrayList<Long>();
                output.put(target, offsets);
            }
            Long tableOffset = Long.valueOf(entry[0]);
            if (!offsets.contains(tableOffset)) {
                offsets.add(tableOffset);
            }
        }
    }

    private void appendStrings(StringBuilder output, List<String> values) {
        for (int i = 0; i < values.size(); i++) {
            if (i > 0) {
                output.append(',');
            }
            output.append(quote(values.get(i)));
        }
    }

    private void appendRawStrings(StringBuilder output, List<String> values) {
        for (int i = 0; i < values.size(); i++) {
            if (i > 0) {
                output.append(',');
            }
            output.append(values.get(i));
        }
    }

    private void field(StringBuilder output, String name, String value, boolean comma, int indent) {
        for (int i = 0; i < indent; i++) {
            output.append("  ");
        }
        output.append(quote(name)).append(": ").append(value);
        if (comma) {
            output.append(',');
        }
        output.append('\n');
    }

    private static long parseHex(String value) {
        String normalized = value.toLowerCase();
        if (normalized.startsWith("0x")) {
            normalized = normalized.substring(2);
        }
        return Long.parseLong(normalized, 16);
    }

    private static String hexAddress(long value) {
        return String.format("0x%08X", value);
    }

    private static String hexOffset(long value) {
        return String.format("0x%X", value);
    }

    private static String sha256(byte[] bytes) throws Exception {
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        byte[] hashed = digest.digest(bytes);
        StringBuilder output = new StringBuilder(hashed.length * 2);
        for (byte value : hashed) {
            output.append(String.format("%02x", value & 0xff));
        }
        return output.toString();
    }

    private static String quote(String value) {
        StringBuilder output = new StringBuilder(value.length() + 2);
        output.append('"');
        for (int i = 0; i < value.length(); i++) {
            char ch = value.charAt(i);
            if (ch == '"' || ch == '\\') {
                output.append('\\').append(ch);
            }
            else if (ch == '\n') {
                output.append("\\n");
            }
            else if (ch == '\r') {
                output.append("\\r");
            }
            else if (ch == '\t') {
                output.append("\\t");
            }
            else if (ch < 0x20) {
                output.append(String.format("\\u%04x", (int) ch));
            }
            else {
                output.append(ch);
            }
        }
        output.append('"');
        return output.toString();
    }
}
