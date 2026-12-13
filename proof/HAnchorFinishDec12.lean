import HAnchorCloseDec12
import HSmallElevenClosedDec12

namespace Formal384b

/-- The original finite labelled statement of WOWII #384b. -/
theorem conjecture384b : Conjecture384b := by
  intro n ord G con
  by_cases eq : triangleValueCount G = 11
  · exact ElevenReuse.original G con eq
  exact Anchored.originalExceptEleven G ord con eq

#print Formal384b.Conjecture384b
#check Formal384b.conjecture384b
#print axioms Formal384b.conjecture384b
end Formal384b
