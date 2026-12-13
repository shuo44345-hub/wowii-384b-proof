# Two-domination and the number of distinct local triangle counts

A Lean 4 proof of [Written on the Wall II, Conjecture 384b](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/).

For each vertex of a finite simple graph $G$, count the triangles containing it. Let $q$ be the number of distinct counts, including zero if it occurs. A set is **two-dominating** if every vertex outside it has at least two neighbors in it. Write $\gamma_2(G)$ for the minimum size of such a set.

For every connected $G$ on $n>2$ vertices,

$$
\gamma_2(G) \le n-\left\lceil\frac{q}{2}\right\rceil
              = \left\lfloor n-\frac{q}{2}\right\rfloor.
$$

The argument uses maximum cuts to find vertices that can be omitted. When the cut alone is too small, the local triangle counts restrict the configurations that can remain. Two finite lemmas handle small spectra; the argument for $q\ge 15$ is uniform.

## Read the proof

- [Paper (23-page PDF)](paper/TwoDomination384b.pdf) · [LaTeX source](paper/TwoDomination384b.tex)
- [Complete Lean project and replay tools](proof/WOWII-384b-Lean4331-upstream-703-sources.zip) · [Clean rebuild summary](proof/REBUILD.md)
- [SimpleGraph theorem](proof/H384UpstreamFinishDec12.lean) · [Finite labelled theorem](proof/HAnchorFinishDec12.lean)

The two displayed Lean files are byte-for-byte copies from the ZIP, not standalone builds. The public theorem is `WrittenOnTheWallII.GraphConjecture384b.conjecture384b`. Its header matches the [pinned Formal Conjectures statement](https://github.com/google-deepmind/formal-conjectures/blob/d688c5f4847c89d25c2415fbc05ba7e3eab68222/FormalConjectures/WrittenOnTheWallII/GraphConjecture384b.lean). The proof imports the graph definitions, not the open-problem file. The labelled theorem is `Formal384b.conjecture384b`.

## Reproduce the check

Use Python 3.10 or newer, Git, [elan](https://github.com/leanprover/elan) and a fresh extraction. These commands start at the repository root on Linux:

```sh
sha256sum -c SHA256SUMS
python3 -m zipfile -e proof/WOWII-384b-Lean4331-upstream-703-sources.zip lean-check
cd lean-check
python3 replay.py
python3 audit384b_sources.py .
lake exe cache get
lake env python3 replay.py --rebuild
```

The first two scripts check the recorded data and the source tree without invoking Lean. The final command runs Lean on all 703 local modules, one at a time. It writes new objects and logs to `replay-out/`; it stops if that directory already exists. The ZIP contains no project binaries. Fetching dependencies requires network access. Keep the supplied lockfile and do not run `lake update`.

The project pins Lean **4.33.1** (`819816b2e0a3bf405af45ae5c7af2491d8f5bee6`) and Mathlib [`0df444a360eaa60ab8c11dca51a86af692955474`](https://github.com/leanprover-community/mathlib4/tree/0df444a360eaa60ab8c11dca51a86af692955474).

All **703 of 703** modules passed a clean source rebuild. The final Lean report is:

```text
'WrittenOnTheWallII.GraphConjecture384b.conjecture384b' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Provenance and terms

Astra, an AI assistant, contributed to the mathematical arguments, the Lean formalization, the manuscript and the verification work. Lean checked the formal theorem and its proof, not the prose of the paper.

The original Lean code and verification scripts are licensed under [Apache-2.0](LICENSE). See [third-party notices](THIRD_PARTY_NOTICES.md) for sources and attribution.

The paper is unsigned. The PDF and LaTeX manuscript are **not** covered by the code license. All rights in the manuscript are reserved; no open license to redistribute or adapt it is granted.
