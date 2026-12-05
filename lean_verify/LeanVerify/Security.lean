import LeanVerify.Invariants
namespace LeanVerify
theorem carbongreen_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : carbongreen_runMint st amt val = none := by
  simp [carbongreen_runMint, hLock]

theorem carbongreen_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * carbongreen_runUnitCostWei) : carbongreen_runMint st amt val = none := by
  unfold carbongreen_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem carbongreen_run_zero_owner_rejected (st : ContractState) :
    carbongreen_runAcceptOwner st 0 = none := by
  simp [carbongreen_runAcceptOwner]
end LeanVerify
