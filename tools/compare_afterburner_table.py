"""Compare a documented cross-title note table, with explicit endian normalization.

The downloaded third-party page remains ignored scratch data. Matching note
values are not evidence that the sound engines share code or a supplier.
"""
from __future__ import annotations
import hashlib
import html
import json
from pathlib import Path
import re
import sys
from urllib.request import Request, urlopen
from . import baseline

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'build/scratch/cross-title-sound'
SOURCE = OUT / 'post53759.html'
URL = 'https://www.smspower.org/forums/post53759#53759'
PSG_HASH = '22e3dc0c197143bb030a64a2900fa02ec3a9694f1cf0ba435dcbc8c1346a0460'
FM_HASH = 'a1bfb2456081414e98d82df487379eb71cc46a9c2becb3dc1ac5a944e4c16830'


def digest(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def parse_post(page: bytes) -> tuple[bytes, bytes]:
    text = page.decode('utf-8', errors='strict')
    anchor = text.index('name="53759"')
    start = text.index('class="postbody"', anchor)
    end = text.index('</td>', start)
    body = html.unescape(re.sub(r'<[^>]+>', ' ', text[start:end]))
    if 'After Burner' not in body or '0x70b42' not in body:
        raise ValueError('source post identity markers missing')
    psg_start = body.index('Data seems to start')
    fm_start = body.index('After that is another table', psg_start)
    fm_end = body.index('They are presumably', fm_start)
    def words(section: str) -> bytes:
        return b''.join(int(x, 16).to_bytes(2, 'big') for x in re.findall(r'\$([0-9A-Fa-f]{4})\b', section))
    psg = words(body[psg_start:fm_start])
    fm = words(body[fm_start:fm_end])
    if len(psg) != 146 or len(fm) != 146 or digest(psg) != PSG_HASH or digest(fm) != FM_HASH:
        raise ValueError('source table transcription changed')
    return psg, fm


def all_offsets(data: bytes, needle: bytes) -> list[int]:
    positions = []
    start = 0
    while True:
        index = data.find(needle, start)
        if index < 0:
            return positions
        positions.append(index)
        start = index + 1


def main() -> int:
    if sys.argv[1:] not in ([], ['--fetch']):
        raise ValueError('usage: python -m tools.compare_afterburner_table [--fetch]')
    if sys.argv[1:] == ['--fetch']:
        OUT.mkdir(parents=True, exist_ok=True)
        req = Request(URL, headers={'User-Agent': 'Shadowrun-provenance-audit/1.0'})
        with urlopen(req, timeout=30) as response:
            page = response.read(2 * 1024 * 1024 + 1)
        if len(page) > 2 * 1024 * 1024:
            raise ValueError('source page exceeds bounded input size')
        parse_post(page)
        SOURCE.write_bytes(page)
    page = SOURCE.read_bytes()
    psg, fm = parse_post(page)
    baseline.verify()
    manifest = json.loads((ROOT / 'reference/manifest.json').read_text(encoding='utf-8'))
    inventory = json.loads((ROOT / 'reference/inventory.json').read_text(encoding='utf-8'))
    local = json.loads((ROOT / 'config/local.paths.json').read_text(encoding='utf-8'))
    iso = Path(local['reference_root']) / next(x['name'] for x in manifest['files'] if x['role'] == 'track_1_data')
    entries = [x for x in inventory['files'] if x['executable_candidate']]
    if len(entries) != 46:
        raise ValueError('executable candidate inventory changed')
    # Source lists 73 words, the first being zero. Compare the next 72 values
    # in both 68000 big-endian and original Z80 little-endian representation.
    values_be = psg[2:]
    values_le = b''.join(values_be[i:i+2][::-1] for i in range(0, len(values_be), 2))
    results = []
    with iso.open('rb') as stream:
        for item in entries:
            stream.seek(item['offset'])
            data = stream.read(item['length'])
            if len(data) != item['length'] or digest(data) != item['sha256']:
                raise ValueError('canonical candidate mismatch: ' + item['filename'])
            for name, needle in (('psg_full_big', psg), ('psg_72_big', values_be),
                                 ('psg_72_little', values_le), ('fm_full_big', fm),
                                 ('fm_72_big', fm[2:])):
                for offset in all_offsets(data, needle):
                    results.append({'file': item['filename'], 'offset': offset, 'form': name})
    report = {'source_url': URL, 'source_description': 'Forum post 53759, an independent After Burner reverse-engineering observation; game revision not independently verified.',
              'source_page_sha256': digest(page), 'post_73_word_psg_big_endian_sha256': digest(psg),
              'post_72_word_psg_big_endian_sha256': digest(values_be), 'post_73_word_fm_big_endian_sha256': digest(fm),
              'candidate_count': len(entries), 'matches': results, 'script_sha256': digest(Path(__file__).read_bytes()),
              'inventory_sha256': digest((ROOT / 'reference/inventory.json').read_bytes()),
              'manifest_sha256': digest((ROOT / 'reference/manifest.json').read_bytes()),
              'reference_iso_sha256': next(x['sha256'] for x in manifest['files'] if x['role'] == 'track_1_data'),
              'MSCDM_sha256': next(x['sha256'] for x in entries if x['filename'] == 'MSCDM.BIN'),
              'notice': 'Word values were normalized for endian comparison. Table identity is not raw cross-title code identity or vendor provenance.'}
    (OUT / 'receipt.json').write_text(json.dumps(report, indent=2, sort_keys=True) + '\n', encoding='utf-8')
    print('CROSS-TITLE NOTE VALUES:', json.dumps(results, sort_keys=True))
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
