import LeanVerify.Invariants
namespace LeanVerify
theorem rlvault_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rlvault_runMint st amt val = none := by
  simp [rlvault_runMint, hLock]

theorem rlvault_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rlvault_runUnitCostWei) : rlvault_runMint st amt val = none := by
  unfold rlvault_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem rlvault_run_zero_owner_rejected (st : ContractState) :
    rlvault_runAcceptOwner st 0 = none := by
  simp [rlvault_runAcceptOwner]
end LeanVerify
