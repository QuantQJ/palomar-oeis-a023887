module

public import Mathlib
public import OeisA023887.Proof

/-!
# A conjecture of V. Yanev in OEIS A023887

OEIS A023887 (https://oeis.org/A023887) is a(n) = sigma_n(n), the sum of the n-th powers of the
divisors of n. A formula line of the entry reads:

> Conjecture: sigma_m(n) = sigma(n^m * rad(n)^(m-1))/sigma(rad(n)^(m-1)) for n > 0 and m > 0,
> where sigma = A000203 and rad = A007947. - Velin Yanev, Aug 24 2017

Here sigma_m(n) is the sum of the m-th powers of the divisors of n, sigma = sigma_1 is the sum of
the divisors (A000203) and rad(n) is the product of the distinct primes dividing n (A007947).

The theorem `OeisA023887.yanev` states the conjecture over the natural numbers: the denominator
divides the numerator, and the quotient is sigma_m(n).

This file is `Challenge.lean` with the proof filled in. The proof is `A023887.yanev` of the module
`OeisA023887.Proof`, which is stated for definitions with the same bodies in the namespace
`A023887`.
-/

@[expose] public section

namespace OeisA023887

/-- sigma_k(n): the sum of the k-th powers of the divisors of n. For k = 1 this is A000203, the
sum of the divisors of n. (It is Mathlib's `ArithmeticFunction.sigma k n`.) -/
def sigmaPow (k n : ℕ) : ℕ := ∑ d ∈ n.divisors, d ^ k

/-- A007947: rad(n), the product of the distinct primes dividing n. (It is Mathlib's
`UniqueFactorizationMonoid.radical n` for natural numbers.) -/
def rad (n : ℕ) : ℕ := ∏ p ∈ n.primeFactors, p

/-- **Conjecture of Velin Yanev in OEIS A023887** (formula line, Aug 24 2017): "sigma_m(n) =
sigma(n^m * rad(n)^(m-1))/sigma(rad(n)^(m-1)) for n > 0 and m > 0, where sigma = A000203 and
rad = A007947."

Stated over the natural numbers, for all n > 0 and m > 0: sigma(rad(n)^(m-1)) divides
sigma(n^m * rad(n)^(m-1)), and sigma_m(n) is the quotient. `m - 1` is the subtraction of natural
numbers, used only for m > 0. -/
theorem yanev (n m : ℕ) (hn : 0 < n) (hm : 0 < m) :
    sigmaPow 1 (rad n ^ (m - 1)) ∣ sigmaPow 1 (n ^ m * rad n ^ (m - 1)) ∧
    sigmaPow m n = sigmaPow 1 (n ^ m * rad n ^ (m - 1)) / sigmaPow 1 (rad n ^ (m - 1)) := by
  exact A023887.yanev n m hn hm

end OeisA023887
