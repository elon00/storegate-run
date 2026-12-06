import LeanVerify.Invariants
namespace LeanVerify
theorem storegate_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : storegate_runMint st amt val = none := by
  simp [storegate_runMint, hLock]

theorem storegate_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * storegate_runUnitCostWei) : storegate_runMint st amt val = none := by
  unfold storegate_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem storegate_run_zero_owner_rejected (st : ContractState) :
    storegate_runAcceptOwner st 0 = none := by
  simp [storegate_runAcceptOwner]
end LeanVerify
