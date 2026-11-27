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

## Compared with the literature

**Pollack–Shapiro (1973), as reconstructed by Yi Liu.** We compared against Yi Liu's account
([*Brocard's problem and variations*](https://researchcommons.waikato.ac.nz/handle/10289/7565), MSc
thesis, University of Waikato, 2013, chapter 5). Liu says she follows Pollack and Shapiro's approach
"with many improvements and enhancements". We have not read the 1973 paper itself.

- **Same starting point:** the χ₄ imbalance of the prime factors of n!. Liu's inequality (5.3.33) is our
  lower bound g(n!) ≥ (v₂(n!) − 2) log 2.
- **Different bound:** Liu bounds the imbalance analytically, with a lower bound on Σ χ₄(m)μ(m)/m
  (Lemma 5.3) and an explicit Chebyshev ψ(x) estimate (§5.4.1), for n ≥ 27,183. She then checks an
  auxiliary inequality "by using Mathematica" for 18 ≤ n ≤ 27,182, and n ≤ 17 by hand (§5.4.2). This
  proof replaces all of that with the elementary bound g(n!) ≤ 3n/8 (`gt_factorial_le`), valid for
  every n, and checks only n < 16 directly.
- **Closest known estimate:** Liu's Lemma 5.6, Σ_{m≤X} χ₄(m)Λ(m)/m ≤ 0.277 for X ≥ e·10⁴. That is a
  1/m-weighted sum. Ours bounds the factorial-weighted sum Σ_{pᵏ≤n} χ₄(p) log p ⌊n/pᵏ⌋.

**Later work.** A literature search on 2026-11-27 found no published proof since 1973 that avoids the
explicit ψ estimate or the large finite check. It also found no earlier source for the uniform bound
g(n!) ≤ 3n/8, and no other formal proof (Lean, Isabelle, Coq, Mizar). It covered Berend–Harmse 2006,
Kihel–Luca 2008, Takeda 2021, Bui–Pratt–Zaharescu 2023, MathOverflow and Math.SE. A search can miss
things, so read this as "none found", not "none exists".

**Scope note.** Erdős and Graham credit Pollack and Shapiro with the coprime case of n! = x⁴ − y⁴, while
Takeda and others credit only y = 1. Which one the 1973 paper proves is unverified here.

## Provenance

Written by Claude (`claude-fable-5-2`) in a sandbox on 2026-11-27, checked independently, and merged
upstream in [open-math-agents#905](https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/905).
