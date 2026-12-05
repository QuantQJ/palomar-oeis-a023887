module

public import Mathlib

/-!
# Statements

The claim of this repository, isolated from its proof. This file imports only Mathlib and contains
no proofs. `Verify.lean` proves `Statements.A023887.Yanev` from the proof module and from
`Solution.lean`, and prints the axioms used.

"Entry" means the page https://oeis.org/A023887 as read on 2026-12-05.
-/

@[expose] public section

namespace Statements

namespace A023887

/-- sigma_k(n): the sum of the k-th powers of the divisors of n. -/
def sigmaPow (k n : ℕ) : ℕ := ∑ d ∈ n.divisors, d ^ k

/-- A007947: rad(n), the product of the distinct primes dividing n. -/
def rad (n : ℕ) : ℕ := ∏ p ∈ n.primeFactors, p

/-- Formula line of A023887, "Conjecture: sigma_m(n) = sigma(n^m * rad(n)^(m-1)) /
sigma(rad(n)^(m-1)) for n > 0 and m > 0, where sigma = A000203 and rad = A007947" (Velin Yanev,
Aug 24 2017). Stated over the natural numbers: the divisor divides exactly, and the quotient
equals sigma_m(n). Source: https://oeis.org/A023887, formula section. -/
def Yanev : Prop :=
  ∀ n m : ℕ, 0 < n → 0 < m →
    sigmaPow 1 (rad n ^ (m - 1)) ∣ sigmaPow 1 (n ^ m * rad n ^ (m - 1)) ∧
    sigmaPow m n = sigmaPow 1 (n ^ m * rad n ^ (m - 1)) / sigmaPow 1 (rad n ^ (m - 1))

end A023887

end Statements
