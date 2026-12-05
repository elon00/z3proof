import LeanVerify.Invariants
namespace LeanVerify
theorem z3proof_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : z3proofMint st amt val = none := by
  simp [z3proofMint, hLock]

theorem z3proof_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * z3proofUnitCostWei) : z3proofMint st amt val = none := by
  unfold z3proofMint
  simp [Nat.not_le_of_lt hUnder]

theorem z3proof_zero_owner_rejected (st : ContractState) :
    z3proofAcceptOwner st 0 = none := by
  simp [z3proofAcceptOwner]
end LeanVerify
