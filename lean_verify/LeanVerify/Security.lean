import LeanVerify.Invariants
namespace LeanVerify
theorem lensgraph_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lensgraph_kitMint st amt val = none := by
  simp [lensgraph_kitMint, hLock]

theorem lensgraph_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lensgraph_kitUnitCostWei) : lensgraph_kitMint st amt val = none := by
  unfold lensgraph_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem lensgraph_kit_zero_owner_rejected (st : ContractState) :
    lensgraph_kitAcceptOwner st 0 = none := by
  simp [lensgraph_kitAcceptOwner]
end LeanVerify
