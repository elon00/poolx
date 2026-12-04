import LeanVerify.Invariants
namespace LeanVerify
theorem poolx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : poolxMint st amt val = none := by
  simp [poolxMint, hLock]

theorem poolx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * poolxUnitCostWei) : poolxMint st amt val = none := by
  unfold poolxMint
  simp [Nat.not_le_of_lt hUnder]

theorem poolx_zero_owner_rejected (st : ContractState) :
    poolxAcceptOwner st 0 = none := by
  simp [poolxAcceptOwner]
end LeanVerify
