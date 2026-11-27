# formal-proofs

Machine-checked Lean 4 proofs of known results from
[formal-conjectures](https://github.com/google-deepmind/formal-conjectures) that had a published
proof but no formal one. Every proof proves the upstream statement exactly (pinned with `type_of%`)
and uses no axioms beyond `propext`, `Classical.choice` and `Quot.sound`.

The proofs were written by Claude (model `claude-fable-5-2`) running in a sandbox, checked
independently, and submitted by [@alan-mroczek](https://github.com/alan-mroczek). They are licensed
under [Apache-2.0](LICENSE): use them, adapt them, move them into Mathlib. Please keep the notice.

## Proofs

| Problem | Statement | Proof idea | Also at |
|---|---|---|---|
| [Erdős 399, Pollack–Shapiro](proofs/Erdos399.erdos_399.variants.pollack_shapiro.lean) | `n ! + 1 ≠ x ^ 4` for all natural `n`, `x` (Pollack and Shapiro, 1973) | Not the paper's route. `n < 16` directly. For `n ≥ 16`, `n! = (x² − 1)(x² + 1)` forces `(x² + 1)/2` to have only prime factors `≡ 1 mod 4`. The completely additive `g` with `g(p) = χ₄(p) log p` satisfies `g(n!) ≤ 3n/8` (a Chebyshev-style bound with the character `χ₄`), while the factorisation and `2^(n/2 + n/4) ∣ n!` force `g(n!) > (n/2 + n/4 − 2) log 2`. | [open-math-agents#905](https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/905) |

## Checking

Each file is a standalone Lean file against formal-conjectures at commit
`9097e2f90e66d2f6244209cb1c07f7120d17ec53` (Lean `v4.33.1`).

```sh
git clone https://github.com/google-deepmind/formal-conjectures
cd formal-conjectures && git checkout 9097e2f90e66d2f6244209cb1c07f7120d17ec53 && lake exe cache get && cd -
./check.sh ../formal-conjectures            # all proofs, or name some: ./check.sh ../formal-conjectures proofs/<id>.lean
```

`check.sh` compiles each proof and prints the axioms its theorem depends on.
