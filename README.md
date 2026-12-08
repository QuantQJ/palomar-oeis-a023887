# A conjecture of V. Yanev in OEIS A023887

Lean 4 / Mathlib proof of the identity

    sigma_m(n) = sigma(n^m * rad(n)^(m-1)) / sigma(rad(n)^(m-1))   for all n >= 1 and m >= 1,

where sigma_m(n) is the sum of the m-th powers of the divisors of n, sigma = sigma_1, and rad(n)
is the product of the distinct primes dividing n. The identity is stated as a conjecture by
Velin Yanev (Aug 24 2017) in the formula section of [A023887](https://oeis.org/A023887)
(a(n) = sigma_n(n)). The theorem `OeisA023887.yanev` says that the denominator divides the
numerator and that sigma_m(n) is the quotient.

The other conjecture in the entry (5 is the only prime in the sequence) is not addressed here.

## Files

- `Challenge.lean`: the definitions and the statement, with `sorry` in place of the proof. Imports only Mathlib.
- `Solution.lean`: the same text with the proof, which uses `OeisA023887/Proof.lean`.
- `OeisA023887/Proof.lean`: the proof, ported to Lean's module system from `lean-verified/Proofs/A023887.lean` of
  [QuantQJ/oeis-proofs](https://github.com/QuantQJ/oeis-proofs/tree/480dcbe0bea4445db630804f579a7ce58700ba2e/lean-verified) with no change to statements or proofs
  (`PORTING.md`).
- `Statements.lean`: the claim as a `Prop`, importing only Mathlib, with no proofs.
- `Verify.lean`: proves the `Prop` of `Statements.lean` from the proof and from `Solution.lean`, and prints the axioms.
- `comparator.json`, `formalization.yaml`: Palomar registry metadata. `formalization.yaml` lists the
  differences between the Lean statement and the wording of the OEIS entry (`fidelity.divergences`).
- `verification/`: record of the local build and checks.

## Building

Lean 4.35.0 (`lean-toolchain`), Mathlib v4.35.0 (`lake-manifest.json`, revision
56a005855ea17e0b0958f73ec801ae140b0a1679); no other dependency.

    lake exe cache get
    lake build

Axioms of `OeisA023887.yanev`: `propext`, `Classical.choice`, `Quot.sound`.

## How this was made

The Lean proof was written by AI coding agents directed by the author, James Campbell Ross Stuart Kerr, and compiled
locally. It has not been reviewed by a third party, and no written proof of the statement is an
approved comment of the OEIS entry.

## Feedback

- If you know an earlier statement, proof or formalization of a result here, please [open an issue](https://github.com/QuantQJ/palomar-oeis-a023887/issues/new) with the reference.
- Reports of an error, a gap in a proof, or a statement that does not say what this README claims are welcome the same way.

## Licence

Apache-2.0 (`LICENSE`).
