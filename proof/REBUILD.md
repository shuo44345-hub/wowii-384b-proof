# Clean rebuild of the 703-module proof

The rebuild began with project sources and **no project object files**. It used Lean 4.33.1 and the locked Mathlib dependency tree on x86-64 Linux, compiling sequentially in dependency order.

| Stage | Passed | Result |
| --- | ---: | --- |
| Labelled core | 697 / 697 | `Formal384b.conjecture384b` |
| Graph definitions, adapter and public statement | 6 / 6 | `WrittenOnTheWallII.GraphConjecture384b.conjecture384b` |

All 703 primary project objects matched the earlier builds byte for byte in the same environment. Warnings occurred in 33 modules; there were no errors. The sum of the per-module times was 2,794.077 seconds. A different machine need not produce matching binary hashes or timings.

The two final declarations depend only on `propext`, `Classical.choice` and `Quot.sound`. Lean checks the finite certificate rules, coverage and witness evaluations. Rebuilding requires no external graph enumerator or SAT solver.

## What the checksums measure

The SHA-256 of the source list is `64561d92f6b29d4c84062803238724e5eb9b1ca0aff7815d1780ea840d78f7ed`. For each local module in ascending module-name order, the list contains the lowercase SHA-256 of the source bytes, two spaces, the relative source path and a line feed.

The source archive includes `replay.py` to check this list, the build order and the recorded endpoint. Its optional `--rebuild` mode invokes Lean. The independent static scanner `audit384b_sources.py` identifies the same 703 sources from imports, with 35 distinct external imports. Its fingerprint uses a different ordering of fields: module name, one space, source SHA-256 and a line feed. The expected value for this format is `16b68dba4acaa658ca16c0be9b0cdd17541899aa9fa9577bf9fb22e7e7d7a253`.

Checksums identify files; running Lean checks the proofs. The source ZIP includes the clean rebuild summary in `verified/clean-summary.json` and the two final axiom reports in `verified/HAnchorFinishDec12.log` and `verified/H384UpstreamFinishDec12.log`.
