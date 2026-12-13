import HAnchorFinishDec12
import H384UpstreamBridgeDec12

/-! Standalone proof of the public WOWII #384b declaration.
The open-problem file itself is neither imported nor used. -/
namespace WrittenOnTheWallII.GraphConjecture384b
open SimpleGraph
variable {α : Type*} [Fintype α] [DecidableEq α]

theorem conjecture384b (G : SimpleGraph α) [DecidableRel G.Adj] (h : G.Connected)
    (hn : 2 < Fintype.card α) :
    let T := Finset.univ.image (numTrianglesAtVertex G)
    (G.kDominationNumber 2 : ℤ) ≤ ⌊(Fintype.card α : ℝ) - T.card / 2⌋ := by
  exact Formal384b.Upstream.ofLabelled Formal384b.conjecture384b G h hn

#check @conjecture384b
#print axioms conjecture384b
end WrittenOnTheWallII.GraphConjecture384b
