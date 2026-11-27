# Reference

For current function matching, follow [definitions.md](definitions.md) and use the [document and attempt-log index](../agent.md).

The canonical inputs remain outside Git at the path configured in ignored `config/local.paths.json`. `reference/manifest.json` is the tracked machine-readable record; `python -m tools.baseline verify` checks it.

| File role | Bytes | SHA-256 |
|---|---:|---|
| Track 1 ISO | 190429184 | `ce44215521192a87587d899f9a5c5fb9e123ca0232ba311e6e0c6badd90e96b2` |
| Track 2 WAV | 15337436 | `179f154b5de900fab6e62f9ae640bb78e1dc70bf917a2ff06c0ff7d9e54289ea` |
| Track 3 WAV | 15690236 | `91cd6bd025ca777ee37aa961be373b648978126998f9cbb136fc9433e858c966` |
| CUE | 407 | `c9a31e153a1ff05197b7973a7b9cdd65d306d501746d1debb4aebb9c0b5fcbf7` |

Both WAVs are stereo, 16-bit, 44.1 kHz PCM. Frame counts are 3,834,348 and 3,922,548. Track 2 has a two-second pregap; track 3 uses index 00 at zero and index 01 at two seconds. Raw-disc provenance is unresolved.

`reference/inventory.json` is the deterministic tracked ISO inventory. `python -m tools.baseline inventory` regenerates it; `extract` writes exact ignored outputs to `extracted/full/` and verifies every file hash. The system-area header tuples are recorded as disc-specific evidence only, not a universal IP/SP extraction convention.

Address-evidence terminology follows Sega's primary [Mega-CD Hardware Manual v1.0](https://segaretro.org/images/5/51/Mega-CD_Hardware_Manual.pdf): the sub-CPU maps `$000000–$07FFFF` as Program RAM, while `$FF8000–$FF81FF` contains sub-CPU registers. Therefore inventory matches for `$0005F8xx` are RAM-address clues only; they neither indicate a hardware-register access nor establish vendor provenance.

The user-supplied Japanese BIOS remains outside Git and is configured only through ignored local paths. VERIFIED locally: `jap_bios.bin`, 131,072 bytes, SHA-256 `923eb9da740f98ab1572085e3d351e2c0982df0906b0b99efb68a9997c94cf8f`; its header contains `MEGA-CD BOOT ROM`, version `1.00p`, and Japan-only region text. This validates the input, not a successful game boot.

## Supporting hardware mapping source

Sega's [Mega-CD software manual, version 0.10, section 2 main CPU mapping](https://segaretro.org/images/archive/6/6f/20190509144929%21Mega-CD_Software_Development_Manual.pdf) identifies the main CPU `$200000` area as Word RAM, with details depending on 1M/2M mode. This is hardware-interface evidence, not a byte match or supplier attribution for the game's shared helper. The configured Japanese BIOS remains a user-supplied comparison input outside Git.

## Cross-title note-value observation

The [SMS Power! post 53759](https://www.smspower.org/forums/post53759#53759), dated 16 September 2008, contains a reverse-engineer's After Burner sound-engine observation and a transcribed note-value table; the original game image and version have not been independently validated here. Captured HTML is ignored under `build/scratch/cross-title-sound/`, with normalized table and source-page hashes in the comparison receipt. Its reported little-endian data must be normalized before comparison with the 68000 big-endian `MSCDM.BIN` words. The post's own multi-title observations make it unsuitable as standalone evidence of one supplier.

## User-local cross-title track

The user-local Robo Aleste (USA) raw track 1 has SHA-256 `cff75008830e6104a70204e59ea77db9730d5fc75a5d6072f18d65a18f52c4c9`; its 14,932,848-byte length and SHA-1 `030aa41cf2603d622565fe66a5fe69e5b99f8de6` agree with [libretro's Redump metadata at revision `969e31a`](https://github.com/libretro/libretro-database/blob/969e31a324119a17add184e8b716315a74adb51b/metadat/redump/Sega%20-%20Mega-CD%20-%20Sega%20CD.dat). Only track 1 was independently checked; its dump chain and other tracks were not. [Sega's product page](https://www.sega.jp/mdmini2/soft/robo-aleste.html) lists Compile as the Japanese title's manufacturer, not as an independently established supplier of matching library bytes. This comparison input is not canonical for Shadowrun and remains outside Git.

## Second user-local cross-title track

Shining Force CD (USA) (5R, 6R) raw track 1 SHA-256 is `16dee9d1821d1dfd006f0219a843d6d80501426aa24ce71c79eeaabfb85e36e6`; its length 68,666,640 and SHA-1 `a1a16248337919f9f2b99149a975b54489b9592a` agree with [libretro's Redump metadata at revision `969e31a`](https://github.com/libretro/libretro-database/blob/969e31a324119a17add184e8b716315a74adb51b/metadat/redump/Sega%20-%20Mega-CD%20-%20Sega%20CD.dat). Only this track was independently checked, not the dump chain or other tracks. Sega lists the title in its [product announcement](https://www.sega.jp/topics/detail/220630_2/); [release credits](https://www.mobygames.com/game/15341/shining-force-cd/releases/sega-cd/) list Sonic Co. and Rit's. These credits are not evidence of every contributor to every embedded library. The user-owned comparison track remains outside Git and is not canonical Shadowrun data.

## Final Fight CD user-local comparison track

The user-local Final Fight CD (USA) (Alt 2) raw track 1 is 28,209,888 bytes, SHA-256 `ae83a9c28640961132511c6878f498b1851bbf0431e4aaef329f889df71c371c`. Its SHA-1 `b29866deca2225faba0e1d4065dce51c8bb23582` and size match [libretro's Redump metadata at revision `969e31a`](https://github.com/libretro/libretro-database/blob/969e31a324119a17add184e8b716315a74adb51b/metadat/redump/Sega%20-%20Mega-CD%20-%20Sega%20CD.dat). Only this track was checked, not the dump chain or other tracks. Sega's [Japanese product page](https://www.sega.jp/mdmini2/soft/final-fight-cd.html) identifies Sega as maker and Capcom as original-game copyright holder, without assigning the source of any embedded routine. This user-owned input is noncanonical and remains outside Git.

## After Burner III user-local comparison track

The user-local After Burner III (USA) raw track 1 is 5,367,264 bytes, SHA-256 `4afb57b9256825e5760aaecdf6dc0493baacb697e0a24e0aab527282f4b7ddd9`. Its SHA-1 `0a917485769f304599897a7e60ee50c5311765c2` and length match [libretro's Redump metadata at revision `969e31a`](https://github.com/libretro/libretro-database/blob/969e31a324119a17add184e8b716315a74adb51b/metadat/redump/Sega%20-%20Mega-CD%20-%20Sega%20CD.dat). Only this track was checked, not its dump chain or other tracks. [Published title credits](https://www.mobygames.com/game/22833/after-burner-iii/credits/sega-cd/) identify CRI and a sound-effects programmer but cannot establish provenance of every embedded routine. This is a different game from the separately reported After Burner note table. User-owned comparison data remain outside Git.
