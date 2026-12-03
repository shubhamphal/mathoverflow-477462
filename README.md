# A Peano Continuum Whose Identity Self-Map Is Isolated (MathOverflow 477462)

This repository provides a complete, self-contained Lean 4 disproof of [MathOverflow question 477462](https://mathoverflow.net/questions/477462) (posed by Benjamin Vejnar on August 23, 2024), simultaneously answering all three parts of Question 1 of Karasova and Vejnar (*Discrete Contin. Dyn. Syst.* 55 (2026), 132-149; arXiv:2509.01340) and Question 10.2(1) of Krupski, Omiljanowski, and Ungeheuer (*Topology Appl.* 202 (2016), 251-268), together with the companion 9-page AMS paper in [`paper/mathoverflow_477462.pdf`](paper/mathoverflow_477462.pdf) ([LaTeX source](paper/mathoverflow_477462.tex)).

## Mathematical summary

A *Peano continuum* is a compact, connected, locally connected, metrizable space. For nondegenerate Peano continua $X$ and $Y$, equip $C(X, Y)$ with the compact-open (equivalently, uniform-convergence) topology, and let $\mathrm{LC}(X, Y) \subseteq C(X, Y)$ be the subspace of continuous maps that are locally constant on some open dense subset of $X$. Vejnar (MathOverflow 477462) asked whether $\mathrm{id}_X$ is never isolated in $C(X, X)$, whether $C(X, Y)$ has no isolated point, and whether $\mathrm{LC}(X, Y)$ is always dense in $C(X, Y)$; Karasova and Vejnar (2026, Question 1) asked whether some nondegenerate Peano continuum $X$ satisfies $\overline{\mathrm{LC}(X, X)} \ne C(X, X)$, $\mathrm{id}_X \notin \overline{\mathrm{LC}(X, X)}$, or openness of $\{\mathrm{id}_X\}$ in $C(X, X)$.

Over seven fine-grained Mathlib imports, we construct $X = \varprojlim (|K_n|, \pi_n)$ starting from $K_0 = \partial\Delta^4 \cong S^3$ by replacing every $3$-simplex $\sigma$ of $K_n$ with a punctured lens space $W_{p(n,\sigma)} = L(p(n,\sigma), 1) \setminus \mathrm{int}(\sigma_0)$ for pairwise distinct odd primes $p(n,\sigma)$, followed by barycentric subdivision. Using purely combinatorial ordered simplicial cochains and Alexander-Whitney cup products, we prove that every $g \in C(X, X)$ uniformly $1/5$-close to $\mathrm{id}_X$ on $|K_0|$ satisfies $g = \mathrm{id}_X$, establishing:

1. **Isolated identity map** (`Mathoverflow477462.exists_peano_continuum_isolated_id`): There exists a nondegenerate Peano continuum $X$ whose identity map $\mathrm{id}_X$ is an isolated point of $C(X, X)$.
2. **Resolution of Karasova-Vejnar Question 1 and MathOverflow 477462 Questions 1-3** (`Mathoverflow477462.exists_peano_continuum_karasova_vejnar`): For this $X$, $\mathrm{id}_X$ is isolated in $C(X, X)$, $\mathrm{id}_X \notin \overline{\mathrm{LC}(X, X)}$, and $\mathrm{LC}(X, X)$ is not dense in $C(X, X)$ (and since the chain recurrent set of $\mathrm{id}_X$ is all of $X$, Question 10.2(1) of Krupski, Omiljanowski, and Ungeheuer 2016 also has a negative answer).
3. **Disproof of MathOverflow 477462** (`Mathoverflow477462.not_mathoverflow_477462`): Direct negation of Questions 1 and 2 of MathOverflow 477462.

## Repository layout

- `Mathoverflow477462.lean` (8,434 lines): Complete, self-contained formalization (namespace `Mathoverflow477462`, 432 declarations: 6 public, 426 private) over seven Mathlib imports, with zero `sorry`, zero `decide` or `native_decide`, zero heartbeat overrides, and strictly standard axioms (`propext`, `Classical.choice`, `Quot.sound`).
- `Challenge.lean` (68 lines), `Solution.lean` (3 lines), `comparator.json`: Challenge/solution interface verifying all three exported theorems via [`leanprover/comparator`](https://github.com/leanprover/comparator).
- `paper/mathoverflow_477462.tex`, `paper/mathoverflow_477462.pdf`: Self-contained 9-page AMS mathematical paper aligned declaration-by-declaration with `Mathoverflow477462.lean`.
- `formalization.yaml`: Palomar `v0.4` formalization manifest.
- `lean-toolchain`, `lakefile.toml`, `lake-manifest.json`: Lean `v4.35.0-rc2` and Mathlib build configuration.

## Building and verifying

```bash
lake exe cache get
lake build
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb formalization.yaml
```

## Authors and license

Authored by Shubham Milind Phal and Gemini (Google DeepMind), and released under the [Apache License 2.0](LICENSE).
