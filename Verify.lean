module

public import Statements
public import Solution
public import OeisA023887.Proof

/-!
# Verify

Proves the statement of `Statements.lean` from the proof module and from `Solution.lean`, proves
that the definitions of `Statements.lean` agree with the copies used there and with Mathlib's
`ArithmeticFunction.sigma` and `UniqueFactorizationMonoid.radical`, and prints the axioms.
-/

@[expose] public section

namespace Verify

/-! ## Bridges: `Statements` and the proof module (namespace `A023887`) -/

theorem sigmaPow_eq : Statements.A023887.sigmaPow = A023887.sigmaPow := rfl

theorem rad_eq : Statements.A023887.rad = A023887.rad := rfl

/-! ## Bridges: `Statements` and `Solution` (namespace `OeisA023887`) -/

theorem solution_sigmaPow_eq : Statements.A023887.sigmaPow = OeisA023887.sigmaPow := rfl

theorem solution_rad_eq : Statements.A023887.rad = OeisA023887.rad := rfl

/-! ## The definitions and Mathlib -/

theorem sigmaPow_eq_sigma (k n : ℕ) :
    Statements.A023887.sigmaPow k n = ArithmeticFunction.sigma k n :=
  A023887.sigmaPow_eq_sigma k n

theorem rad_eq_radical (n : ℕ) :
    Statements.A023887.rad n = UniqueFactorizationMonoid.radical n :=
  A023887.rad_eq_radical n

/-! ## The statement -/

theorem A023887_yanev : Statements.A023887.Yanev :=
  fun n m hn hm => A023887.yanev n m hn hm

/-- The theorem of `Solution.lean` has the type recorded in `Statements.lean`. -/
theorem solution_yanev : Statements.A023887.Yanev :=
  fun n m hn hm => OeisA023887.yanev n m hn hm

end Verify

#print axioms Verify.A023887_yanev
#print axioms Verify.solution_yanev
#print axioms OeisA023887.yanev
