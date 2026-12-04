import LeanVerify.Invariants
namespace LeanVerify
theorem eprom_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : epromMint st amt val = none := by
  simp [epromMint, hLock]

theorem eprom_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * epromUnitCostWei) : epromMint st amt val = none := by
  unfold epromMint
  simp [Nat.not_le_of_lt hUnder]

theorem eprom_zero_owner_rejected (st : ContractState) :
    epromAcceptOwner st 0 = none := by
  simp [epromAcceptOwner]
end LeanVerify
