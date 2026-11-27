# Erdős 399 — Erdős–Obláth: `n! ≠ xᵏ ± yᵏ`

**Statement** (formal-conjectures `Erdos399.erdos_399.variants.erdos_oblath`, at commit `9097e2f9`):

```lean
theorem erdos_399.variants.erdos_oblath {n x y k : ℕ} :
    x.Coprime y → 1 < x * y → 2 < k → k ≠ 4 →
      n ! ≠ x ^ k + y ^ k ∧ n ! + y ^ k ≠ x ^ k
```

No factorial is a sum or difference of two coprime k-th powers (xy > 1, k > 2, k ≠ 4). Proved by
P. Erdős and R. Obláth, "Über diophantische Gleichungen der Form n! = xᵖ ± yᵖ und n! ± m! = xᵖ",
*Acta Sci. Math. (Szeged)* 8 (1937), 241–255
([scan](https://users.renyi.hu/~p_erdos/1937-09.pdf)), Satz 1 and Satz 2.

## Proof idea

The worker's own summary; checked only in that Lean accepts the file.

- **Reduce the exponent:** k > 2, k ≠ 4 means 8 ∣ k or an odd prime p ∣ k, so the problem becomes
  n! = Xᵖ ± Yᵖ (X, Y coprime) or X⁸ ± Y⁸. The X⁸ + Y⁸ case is upstream's proved `cambie` theorem
  (a fourth-power sum, ruled out mod 8). n ≤ 3 is a size argument.
- **Cyclotomic factor:** Q = (Xᵖ ± Yᵖ)/(X ± Y) has only prime factors ≡ 1 mod p, apart from at most
  one factor p (Mathlib's `emultiplicity_geom_sum₂_eq_one`). For exponent 8, (X² + Y²)(X⁴ + Y⁴) has
  only odd primes ≡ 1 mod 4 and is not divisible by 8.
- **Factorial estimate, for every modulus m ≥ 3, without Dirichlet characters:** with
  ε(k) = [k ≡ 1 mod m] − [k ≡ −1 mod m], the partial sums of ε lie in {0, 1}. Writing log = Λ ∗ 1 and
  swapping sums gives Σ_{d≤n} Λ(d) ℓ(d) ⌊n/d⌋ ≤ log n! + n − log 2 ⌊n/2⌋, for weights with
  ℓ(d) ≤ 2 − 1/(m−1) when d ≡ 1 mod m, ℓ(d) ≤ 1 when gcd(d, m) > 1, and ℓ(d) ≤ 0 otherwise.
- **Endgame:** for n ≥ 64 this contradicts Q being a large divisor of n! built from primes ≡ 1 mod p
  (p = 3 and exponent 8 need a few explicit extra terms). 4 ≤ n < 64 is a finite computation
  (`decide +kernel`).

## Compared with the literature

Checked against the 1937 paper (scan above) and a literature search on 2026-11-27.

- **Same strategy as Erdős–Obláth.** They factor n! = B₁B₂ with B₂ = (xᵖ ± yᵖ)/(x ± y), use that B₂'s
  primes are ≡ 1 mod 2p (apart from at most one factor p), and compare with an explicit, elementary
  bound on the part of n! made of such primes (their formula (V), "von Anfang an gültig"). Their
  analytic inequality fails for n ≥ 20, and they check n ≤ 19 numerically. Eighth-power differences
  are their Satz 2.
- **Different estimate.** Their formula (V) bounds the primes ≡ 1 mod a by the residue of the prime q
  itself. The bound here classifies prime powers qʲ, uses the signed comparison of the classes 1 and −1,
  and is relative to the rest of n! with an additive n. The search found no earlier source for this
  form of the bound. A search can miss things, so read that as "none found".
- **Other formal proofs:** none found in Lean, Isabelle, Coq or Mizar. In formal-conjectures the
  statement is still `sorry`.

## Provenance

Written by Claude (`claude-fable-5-2`) in a sandbox on 2026-11-27, checked independently, and submitted
upstream as [open-math-agents#1143](https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/1143).
The worker was given the earlier [Pollack–Shapiro proof](../Erdos399.erdos_399.variants.pollack_shapiro/)
and its notes as hints, with a suggestion that the character-weighted counting might transfer.
