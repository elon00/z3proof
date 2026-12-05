import LeanVerify.Correctness
namespace LeanVerify
def z3proofInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (z3proofMint z3proofInit 2 (2 * z3proofUnitCostWei)).isSome = true := by decide
example : z3proofMint { z3proofInit with locked := 2 } 1 z3proofUnitCostWei = none := by decide
example : z3proofAcceptOwner z3proofInit 0 = none := by decide
end LeanVerify
