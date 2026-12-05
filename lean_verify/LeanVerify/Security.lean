import LeanVerify.Invariants
namespace LeanVerify
theorem breakerx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : breakerx_kitMint st amt val = none := by
  simp [breakerx_kitMint, hLock]

theorem breakerx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * breakerx_kitUnitCostWei) : breakerx_kitMint st amt val = none := by
  unfold breakerx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem breakerx_kit_zero_owner_rejected (st : ContractState) :
    breakerx_kitAcceptOwner st 0 = none := by
  simp [breakerx_kitAcceptOwner]
end LeanVerify
