import LeanVerify.Invariants
namespace LeanVerify
theorem trackx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : trackxMint st amt val = none := by
  simp [trackxMint, hLock]

theorem trackx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * trackxUnitCostWei) : trackxMint st amt val = none := by
  unfold trackxMint
  simp [Nat.not_le_of_lt hUnder]

theorem trackx_zero_owner_rejected (st : ContractState) :
    trackxAcceptOwner st 0 = none := by
  simp [trackxAcceptOwner]
end LeanVerify
