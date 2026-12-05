import LeanVerify.Invariants
namespace LeanVerify
theorem breakerx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : breakerx_lensMint st amt val = none := by
  simp [breakerx_lensMint, hLock]

theorem breakerx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * breakerx_lensUnitCostWei) : breakerx_lensMint st amt val = none := by
  unfold breakerx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem breakerx_lens_zero_owner_rejected (st : ContractState) :
    breakerx_lensAcceptOwner st 0 = none := by
  simp [breakerx_lensAcceptOwner]
end LeanVerify
