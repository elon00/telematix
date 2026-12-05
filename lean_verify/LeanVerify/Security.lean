import LeanVerify.Invariants
namespace LeanVerify
theorem telematix_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : telematixMint st amt val = none := by
  simp [telematixMint, hLock]

theorem telematix_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * telematixUnitCostWei) : telematixMint st amt val = none := by
  unfold telematixMint
  simp [Nat.not_le_of_lt hUnder]

theorem telematix_zero_owner_rejected (st : ContractState) :
    telematixAcceptOwner st 0 = none := by
  simp [telematixAcceptOwner]
end LeanVerify
