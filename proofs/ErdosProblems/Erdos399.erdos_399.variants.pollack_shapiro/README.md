# Erdős 399 — Pollack–Shapiro: `n! + 1 ≠ x⁴`

**Statement** (formal-conjectures `Erdos399.erdos_399.variants.pollack_shapiro`, at commit `9097e2f9`):

```lean
theorem erdos_399.variants.pollack_shapiro (n x : ℕ) : n ! + 1 ≠ x ^ 4
```

There is no factorial one less than a fourth power. Proved by R. M. Pollack and H. N. Shapiro, "The next
to last case of a factorial diophantine equation", *Comm. Pure Appl. Math.* 26 (1973), 313–325.

## Proof idea

- **n < 16:** for each n, an explicit y with y⁴ < n! + 1 < (y + 1)⁴.
- **n ≥ 16:** if n! + 1 = x⁴, then x is odd and n! = (x² − 1)(x² + 1). Every odd prime factor of
  (x² + 1)/2 is ≡ 1 mod 4. Let g be the completely additive function with g(p) = χ₄(p) log p.
  - **Upper bound:** g(n!) ≤ 3n/8, from the identity (χ₄Λ) ∗ ζ = (χ₄ log) ∗ f with f = (χ₄μ) ∗ ζ ≥ 0.
    The partial sums F of f satisfy F(N) ≤ N + F(N/3), so F(N) ≤ 3N/2, and an alternating sum over
    pairs of odd t telescopes.
  - **Lower bound:** the factorisation and 2^(n/2 + n/4) ∣ n! force g(n!) > (n/2 + n/4 − 2) log 2.
  - The two bounds contradict each other.

## Compared with Pollack–Shapiro

Same starting point: the χ₄ imbalance of the prime factors of n!. Their analytic estimates
(character-weighted Möbius sums, explicit Chebyshev bounds and the prime number theorem for
n ≥ 27,183, plus a computer check below that) are replaced by an elementary bound g(n!) ≤ 3n/8
that holds for all n ≥ 16. The comparison follows Yi Liu's reconstruction of their proof
([*Brocard's problem and variations*](https://researchcommons.waikato.ac.nz/handle/10289/7565),
MSc thesis, University of Waikato, 2013, chapter 5). We have not read the 1973 paper, and we have
not searched for later simpler proofs.

## Provenance

Written by Claude (`claude-fable-5-2`) in a sandbox on 2026-11-27, checked independently, and merged
upstream in [open-math-agents#905](https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/905).
