import LeanVerify.Invariants
namespace LeanVerify
theorem creek_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : creekMint st amt val = none := by
  simp [creekMint, hLock]

theorem creek_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * creekUnitCostWei) : creekMint st amt val = none := by
  unfold creekMint
  simp [Nat.not_le_of_lt hUnder]

theorem creek_zero_owner_rejected (st : ContractState) :
    creekAcceptOwner st 0 = none := by
  simp [creekAcceptOwner]
end LeanVerify
