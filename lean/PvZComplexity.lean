import Std

/-! Machine-checked semantics shared by the paper's models.
The theorems quantify over semantics. Turing-machine bounds and the binding to
particular game editions are established separately in the paper. -/

namespace PvZComplexity

/-- Joint input (player action, outcome) is represented by an arbitrary type. -/
structure Rules (S I : Type) where
  initial : S
  step : S → I → Option S
  win : S → Bool

inductive Play (r : Rules S I) : S → List I → S → Prop
  | nil (s) : Play r s [] s
  | cons (h : r.step s i = some t) (tail : Play r t is u) :
      Play r s (i :: is) u

def replay (r : Rules S I) (s : S) : List I → Option S
  | [] => some s
  | i :: is => (r.step s i).bind fun t => replay r t is

theorem replay_iff_play (r : Rules S I) (s : S) (is : List I) (t : S) :
    replay r s is = some t ↔ Play r s is t := by
  induction is generalizing s with
  | nil =>
    constructor
    · intro h
      cases Option.some.inj h
      exact .nil _
    · intro h
      cases h
      rfl
  | cons i is ih =>
    constructor
    · intro h
      cases hs : r.step s i with
      | none => simp [replay, hs] at h
      | some u =>
        exact .cons hs ((ih u).mp (by simpa [replay, hs] using h))
    · intro h
      cases h with
      | cons hs tail => simp [replay, hs, (ih _).mpr tail]

def WinsBy (r : Rules S I) (horizon : Nat) : Prop :=
  ∃ is t, is.length ≤ horizon ∧ Play r r.initial is t ∧ r.win t = true

def check (r : Rules S I) (horizon : Nat) (is : List I) : Bool :=
  decide (is.length ≤ horizon) &&
    ((replay r r.initial is).map r.win).getD false

theorem check_iff (r : Rules S I) (horizon : Nat) (is : List I) :
    check r horizon is = true ↔
      is.length ≤ horizon ∧ ∃ t, Play r r.initial is t ∧ r.win t = true := by
  cases h : replay r r.initial is with
  | none =>
    simp [check, h, ← replay_iff_play]
  | some t =>
    simp [check, h, ← replay_iff_play]

theorem winsBy_iff_certificate (r : Rules S I) (horizon : Nat) :
    WinsBy r horizon ↔ ∃ is, check r horizon is = true := by
  simp only [WinsBy, check_iff]
  constructor
  · rintro ⟨is, t, hlen, hplay, hwin⟩
    exact ⟨is, hlen, t, hplay, hwin⟩
  · rintro ⟨is, hlen, t, hplay, hwin⟩
    exact ⟨is, t, hlen, hplay, hwin⟩

theorem winsBy_mono (r : Rules S I) {h k : Nat} (hle : h ≤ k) :
    WinsBy r h → WinsBy r k := by
  rintro ⟨is, t, hlen, hp, hw⟩
  exact ⟨is, t, Nat.le_trans hlen hle, hp, hw⟩

/-- Feasibility is checked state by state. An impossible draw is rejected. -/
def randomRules (s₀ : S) (win : S → Bool) (possible : S → A → R → Bool)
    (step : S → A → R → Option S) : Rules S (A × R) where
  initial := s₀
  win := win
  step s ar := if possible s ar.1 ar.2 then step s ar.1 ar.2 else none

theorem impossible_draw_rejected (s₀ : S) (win : S → Bool)
    (possible : S → A → R → Bool) (step : S → A → R → Option S)
    (hs : possible s a z = false) :
    (randomRules s₀ win possible step).step s (a, z) = none := by
  simp [randomRules, hs]

/-- Iteration uses the state of the controller as part of S when it has memory. -/
def iter (f : S → S) : Nat → S → S
  | 0, s => s
  | n + 1, s => iter f n (f s)

theorem iter_add (f : S → S) (m n : Nat) (s : S) :
    iter f (m + n) s = iter f n (iter f m s) := by
  induction m generalizing s with
  | zero => simp [iter]
  | succ m ih => rw [Nat.succ_add]; exact ih (f s)

theorem periodic_boundary (f : S → S) (s : S) (k : Nat)
    (cycle : iter f k s = s) (j : Nat) :
    iter f (j * k) s = s := by
  induction j with
  | zero => simp [iter]
  | succ j ih => rw [Nat.succ_mul, iter_add, ih, cycle]

/-- A safe period proves safety at every tick, including the interior. -/
theorem periodic_safe (f : S → S) (safe : S → Prop) (s : S)
    (k : Nat) (hk : 0 < k) (cycle : iter f k s = s)
    (interior : ∀ i < k, safe (iter f i s)) (t : Nat) :
    safe (iter f t s) := by
  have eq : (t / k) * k + t % k = t := by
    rw [Nat.mul_comm (t / k) k, Nat.add_comm]
    exact Nat.mod_add_div t k
  rw [← eq, iter_add, periodic_boundary f s k cycle]
  exact interior _ (Nat.mod_lt _ hk)

/-- A robust invariant works for every legal disturbance sequence. -/
theorem invariant_safe (f : S → D → S) (allowed : S → D → Prop)
    (K safe : S → Prop) (sub : ∀ s, K s → safe s)
    (closed : ∀ s d, K s → allowed s d → K (f s d))
    (trajectory : Nat → S) (disturbance : Nat → D)
    (start : K (trajectory 0))
    (legal : ∀ n, allowed (trajectory n) (disturbance n))
    (step : ∀ n, trajectory (n + 1) = f (trajectory n) (disturbance n)) :
    ∀ n, safe (trajectory n) := by
  have inK : ∀ n, K (trajectory n) := by
    intro n
    induction n with
    | zero => exact start
    | succ n ih =>
      rw [step]
      exact closed _ _ ih (legal n)
  exact fun n => sub _ (inK n)

/-- Succinct reachability recurrence. With self-loops at every vertex it
checks reachability by at most (2^k) transitions. -/
def PowWalk (edge : S → S → Prop) : Nat → S → S → Prop
  | 0, s, t => edge s t
  | k + 1, s, t => ∃ u, PowWalk edge k s u ∧ PowWalk edge k u t

def Walk (edge : S → S → Prop) : Nat → S → S → Prop
  | 0, s, t => s = t
  | n + 1, s, t => ∃ u, edge s u ∧ Walk edge n u t

theorem walk_add (edge : S → S → Prop) (m n : Nat) (s t : S) :
    Walk edge (m + n) s t ↔ ∃ u, Walk edge m s u ∧ Walk edge n u t := by
  induction m generalizing s with
  | zero => simp [Walk]
  | succ m ih =>
    rw [Nat.succ_add]
    constructor
    · rintro ⟨v, hv, hw⟩
      obtain ⟨u, h1, h2⟩ := (ih v).mp hw
      exact ⟨u, ⟨v, hv, h1⟩, h2⟩
    · rintro ⟨u, ⟨v, hv, h1⟩, h2⟩
      exact ⟨v, hv, (ih v).mpr ⟨u, h1, h2⟩⟩

theorem powWalk_iff (edge : S → S → Prop) (k : Nat) (s t : S) :
    PowWalk edge k s t ↔ Walk edge (2 ^ k) s t := by
  induction k generalizing s t with
  | zero => simp [PowWalk, Walk]
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_two, walk_add]
    simp [PowWalk, ih]

/-- Perfect-information recurrence over a finite enumerated action list.
For games in the paper, terminal states are absorbing and the list is nonempty. -/
structure Arena (S : Type) where
  successors : S → List S
  playerTurn : S → Bool
  good : S → Bool

def wins (g : Arena S) : Nat → S → Prop
  | 0, s => g.good s = true
  | n + 1, s =>
    if g.playerTurn s then ∃ t ∈ g.successors s, wins g n t
    else ∀ t ∈ g.successors s, wins g n t

def evaluate (g : Arena S) : Nat → S → Bool
  | 0, s => g.good s
  | n + 1, s =>
    if g.playerTurn s then (g.successors s).any (evaluate g n)
    else (g.successors s).all (evaluate g n)

theorem evaluate_iff (g : Arena S) (n : Nat) (s : S) :
    evaluate g n s = true ↔ wins g n s := by
  induction n generalizing s with
  | zero => rfl
  | succ n ih =>
    cases h : g.playerTurn s <;>
      simp [wins, evaluate, h, List.any_eq_true, List.all_eq_true, ih]

#print axioms winsBy_iff_certificate
#print axioms periodic_safe
#print axioms invariant_safe
#print axioms powWalk_iff
#print axioms evaluate_iff

end PvZComplexity
