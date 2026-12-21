import PvZComplexity

namespace PvZComplexity.Circuit

/-- Boolean formula examples use CNF with zero-based variable indices. -/
abbrev Literal := Nat × Bool
abbrev CNF := List (List Literal)

def evalCNF (formula : CNF) (bits : List Bool) : Bool :=
  formula.all fun clause =>
    clause.any fun (idx, value) => bits[idx]? == some value

/-- The generalized model admits a formula in its terminal test.
This is not a reduction using native units or board geometry. -/
def assignmentRules (formula : CNF) (width : Nat) : Rules (List Bool) Bool where
  initial := []
  step s b := some (b :: s)
  win s := decide (s.length = width) && evalCNF formula s.reverse

theorem replay_bits (formula : CNF) (width : Nat) (s bits : List Bool) :
    replay (assignmentRules formula width) s bits = some (bits.reverse ++ s) := by
  induction bits generalizing s with
  | nil => rfl
  | cons b bits ih =>
    change replay (assignmentRules formula width) (b :: s) bits = _
    rw [ih]
    simp [List.reverse_cons, List.append_assoc]

theorem cnf_reduction (formula : CNF) (width : Nat) :
    WinsBy (assignmentRules formula width) width ↔
      ∃ bits : List Bool, bits.length = width ∧ evalCNF formula bits = true := by
  rw [winsBy_iff_certificate]
  constructor
  · rintro ⟨bits, hb⟩
    simp only [check, show (assignmentRules formula width).initial = [] from rfl, replay_bits, List.append_nil] at hb
    simp [assignmentRules] at hb
    exact ⟨bits, hb.2.1, hb.2.2⟩
  · rintro ⟨bits, hlen, heval⟩
    refine ⟨bits, ?_⟩
    simp only [check, show (assignmentRules formula width).initial = [] from rfl, replay_bits, List.append_nil]
    simp [assignmentRules, hlen, heval]

#print axioms cnf_reduction

end PvZComplexity.Circuit
