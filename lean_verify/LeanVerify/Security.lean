import LeanVerify.Invariants
namespace LeanVerify
theorem bazaarx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bazaarx_kitMint st amt val = none := by
  simp [bazaarx_kitMint, hLock]

theorem bazaarx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bazaarx_kitUnitCostWei) : bazaarx_kitMint st amt val = none := by
  unfold bazaarx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem bazaarx_kit_zero_owner_rejected (st : ContractState) :
    bazaarx_kitAcceptOwner st 0 = none := by
  simp [bazaarx_kitAcceptOwner]
end LeanVerify
