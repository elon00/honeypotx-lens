import LeanVerify.Invariants
namespace LeanVerify
theorem honeypotx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : honeypotx_lensMint st amt val = none := by
  simp [honeypotx_lensMint, hLock]

theorem honeypotx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * honeypotx_lensUnitCostWei) : honeypotx_lensMint st amt val = none := by
  unfold honeypotx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem honeypotx_lens_zero_owner_rejected (st : ContractState) :
    honeypotx_lensAcceptOwner st 0 = none := by
  simp [honeypotx_lensAcceptOwner]
end LeanVerify
