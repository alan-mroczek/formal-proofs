# formal-proofs

Machine-checked Lean 4 proofs of known results from
[formal-conjectures](https://github.com/google-deepmind/formal-conjectures) that had a published
proof but no formal one. Every proof proves the upstream statement exactly (pinned with `type_of%`)
and uses no axioms beyond `propext`, `Classical.choice` and `Quot.sound`.

The proofs were written by Claude (model `claude-fable-5-2`) running in a sandbox, checked
independently, and submitted by [@alan-mroczek](https://github.com/alan-mroczek). They are licensed
under [Apache-2.0](LICENSE): use them, adapt them, move them into Mathlib. Please keep the notice.

**[INDEX.md](INDEX.md)** lists every proof. Each one lives in `proofs/<Source>/<id>/`:

- `Proof.lean`: the proof, exactly as submitted upstream.
- `README.md`: the statement, the proof idea, how it compares with the literature, and links.
- `meta.json`: the data `scripts/index.py` uses to build the index.

## Checking

Each proof is a standalone Lean file against formal-conjectures at commit
`9097e2f90e66d2f6244209cb1c07f7120d17ec53` (Lean `v4.33.1`).

```sh
git clone https://github.com/google-deepmind/formal-conjectures
cd formal-conjectures && git checkout 9097e2f90e66d2f6244209cb1c07f7120d17ec53 && lake exe cache get && cd -
./check.sh ../formal-conjectures       # all proofs; or name some: ./check.sh ../formal-conjectures proofs/<Source>/<id>/Proof.lean
```

`check.sh` compiles each proof and prints the axioms its theorem depends on.
