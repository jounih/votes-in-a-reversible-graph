# Votes in a Reversible Graph: Spectral History Reconstruction & Standalone Zero-Mathlib Lean 4.37.1 Proofs

**Author:** Jouni Helminen

Standalone companion repository for [`main.pdf`](main.pdf) ([`main.tex`](main.tex), interactive demo [`demo.html`](demo.html)), proving how a reversible self-rewriting graph computes a running majority vote in its geometry and how its anonymous spectral trace $M_t = \operatorname{Tr}(A_t^9)/72$ encodes the entire history:

- **Static Snapshot:** Graph size and $M_t$ uniquely recover the exact vote totals (discarding $\log_2 \binom{T}{p}$ order bits — minimal sufficient statistic for unknown bias).
- **Temporal Third Difference:** Measuring $M_t$ over time unconditionally recovers every single ordered input bit via $\nabla^3 M_{16 + 4i} = q_i - q_{i-1}$, even if all vertex labels are scrambled at every tick.
- **Full Standalone Zero-Mathlib Lean 4.37.1 Proof (`88` Public Theorems):** [`lean/RoadVoteSpectralHistory1711.lean`](lean/RoadVoteSpectralHistory1711.lean) machine-checks all 5 pillars (`Q12` quaternion collision algebra & 60/120 transparent-tile classification, gap-skipping majority grid walk, static quadratic recovery + `1100` vs `0011` witness, unconditional $\nabla^3 M_{16+4i} = q_i - q_{i-1}$ inversion, and exact 4/6/8-step walk-lift classification yielding the factor `72`) using strictly `Init.Omega` + `Init.Grind` (zero Mathlib, zero `sorry`, zero custom axioms, zero `native_decide`):

```bash
lean -DwarningAsError=true lean/RoadVoteSpectralHistory1711.lean
```

## License

Manuscript (`main.tex`, `main.pdf`): CC BY 4.0. Code and Lean formalization: MIT.
