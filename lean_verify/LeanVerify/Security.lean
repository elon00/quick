import LeanVerify.Invariants
namespace LeanVerify
theorem quick_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quickMint st amt val = none := by
  simp [quickMint, hLock]

theorem quick_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quickUnitCostWei) : quickMint st amt val = none := by
  unfold quickMint
  simp [Nat.not_le_of_lt hUnder]

theorem quick_zero_owner_rejected (st : ContractState) :
    quickAcceptOwner st 0 = none := by
  simp [quickAcceptOwner]
end LeanVerify
