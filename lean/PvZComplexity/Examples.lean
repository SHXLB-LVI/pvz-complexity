import PvZComplexity

namespace PvZComplexity.Examples

/-! Independent toy rules. Coordinates, times and damage are chosen for tests.
This module neither loads nor emulates a commercial game executable. -/

inductive Move
  | wait
  | fire (lane : Bool)
  deriving Repr, DecidableEq

structure Zombie where
  lane : Bool
  x : Nat
  hp : Nat
  speed : Nat
  deriving Repr, DecidableEq

structure Shell where
  lane : Bool
  fuse : Nat
  deriving Repr, DecidableEq

structure Board where
  zombies : List Zombie
  shell : Option Shell := none
  reload : Nat := 0
  lost : Bool := false
  deriving Repr, DecidableEq

/-- Resolve the shell before movement and check the left boundary after it. -/
def tick (b : Board) : Board :=
  let detonates := b.shell.filter (fun q => q.fuse ≤ 1)
  let hurt := b.zombies.map fun z =>
    if (detonates.map (·.lane) == some z.lane) then { z with hp := z.hp - 4 } else z
  let alive := (hurt.filter (fun z => z.hp > 0)).map fun z =>
    { z with x := z.x - z.speed }
  { zombies := alive
    shell := if detonates.isSome then none else b.shell.map fun q => { q with fuse := q.fuse - 1 }
    reload := b.reload - 1
    lost := b.lost || alive.any (fun z => z.x == 0) }

def advance (b : Board) (a : Move) : Option Board :=
  if b.lost || b.zombies.isEmpty then none else
  match a with
  | .wait => some (tick b)
  | .fire lane =>
    if b.reload == 0 && b.shell.isNone then
      some (tick { b with shell := some ⟨lane, 2⟩, reload := 5 })
    else none

def initial (lane : Bool) : Board := { zombies := [⟨lane, 2, 4, 1⟩] }

def cannonTrial (lane : Bool) : Rules Board Move where
  initial := initial lane
  step := advance
  win b := !b.lost && b.zombies.isEmpty

example : check (cannonTrial false) 2 [.fire false, .wait] = true := by decide
example : check (cannonTrial false) 2 [.fire true, .wait] = false := by decide
example : check (cannonTrial false) 2 [.wait, .fire false] = false := by decide
example : check (cannonTrial false) 2 [.fire false, .fire false] = false := by decide
example : check (cannonTrial false) 1 [.fire false, .wait] = false := by decide
example : WinsBy (cannonTrial false) 2 :=
  (winsBy_iff_certificate _ _).mpr ⟨[.fire false, .wait], by decide⟩

/-- Both layouts are possible; one guessed move cannot cover both lanes. -/
abbrev GuessWin (lane : Bool) (move : Bool) :=
  check (cannonTrial lane) 2 [.fire move, .wait] = true

theorem with_preview : ∀ lane, ∃ move, GuessWin lane move := by
  intro lane
  cases lane
  · exact ⟨false, by decide⟩
  · exact ⟨true, by decide⟩

theorem without_preview : ¬ ∃ move, ∀ lane, GuessWin lane move := by
  rintro ⟨move, h⟩
  cases move
  · exact (by decide : ¬ GuessWin true false) (h true)
  · exact (by decide : ¬ GuessWin false true) (h false)

def randomTrial : Rules (Option Board) (Move × Bool) :=
  randomRules none (fun b => b.any fun b => !b.lost && b.zombies.isEmpty)
    (fun s _ z => s.isNone || !z)
    (fun s a z => (advance (s.getD (initial z)) a).map some)

example : check randomTrial 2 [(.fire true, true), (.wait, false)] = true := by decide
example : check randomTrial 2 [(.fire true, true), (.wait, true)] = false := by decide

#print axioms with_preview
#print axioms without_preview

end PvZComplexity.Examples
