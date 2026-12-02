# Rights and third-party notices

This is an unofficial reverse-engineering and preservation research project.
Shadowrun, the original Sega CD game, its code and assets, and Sega's BIOS remain
the property of their respective rights holders. Publication of analysis or
reconstructed assembly does not claim ownership of those materials or grant a
license to the original game. No rights-holder endorsement is claimed.

The public tree contains maintained assembly, project tooling, patches, tests,
documentation, hashes, address/catalog metadata, selected instruction evidence,
and compact verification records. It does not contain original disc tracks,
complete extracted game/vendor modules, BIOS images, music, graphics, rebuilt
discs, or raw memory captures. Obtain and configure the required inputs yourself;
the project does not provide download links to game or BIOS files.

No general license has yet been selected for project-authored contributions.
Do not assume that this entire repository is MIT, public domain, or licensed by
the original game's rights holders. Preserve authorship and provenance when
continuing the research, and establish appropriate permissions before other
redistribution. This notice records the project's publication boundary; it is
not a legal determination about every possible use of reverse-engineered code.

Third-party dependencies are fetched separately into ignored directories. Their
own licenses apply; fetching them does not bring them under this project's terms.
The pinned tool identities, upstream locations, and license notes are in
[TOOLCHAIN.md](docs/TOOLCHAIN.md) and `config/*lock.json`:

- vasm: upstream package terms, including non-commercial-use restrictions.
- scdtools: GPL-2.0-or-later.
- BlastEm: GPL-3.0-or-later. The maintained
  [headless-debugger patch](patches/blastem-1.0.0-headless-debugger.patch) is a
  modification to that upstream work; retain the upstream license and attribution.
  The upstream notices include Copyright 2013–2016 Michael Pavone (`blastem.c`)
  and Copyright 2013 Michael Pavone (`render_sdl.c`). The patch changes early
  headless-mode handling, debugger/console behavior, and renderer-dependent
  calls; it is identified as a derived tool, not an official upstream binary.
  The upstream [GPL text](LICENSES/BlastEm-GPL-3.0-or-later.txt) is included verbatim
  from the hash-verified source archive at revision `2b2a182f4522`. The patch
  remains GPL-3.0-or-later; this does not license unrelated game-derived source.
- Genesis Plus GX: its upstream non-commercial license and component-specific
  licenses. Do not infer that every component has one permissive license.
- Capstone, pywinpty, w64devkit, and bundled components: retain their respective
  upstream notices and comply with their terms if redistributing them.

No upstream dependency binaries or complete dependency source trees are included
in this publication. See [PUBLICATION.md](docs/PUBLICATION.md) for the audit scope
and exclusions.
