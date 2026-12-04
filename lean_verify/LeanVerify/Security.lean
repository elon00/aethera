import LeanVerify.Invariants
namespace LeanVerify
theorem aethera_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aetheraMint st amt val = none := by
  simp [aetheraMint, hLock]

theorem aethera_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aetheraUnitCostWei) : aetheraMint st amt val = none := by
  unfold aetheraMint
  simp [Nat.not_le_of_lt hUnder]

theorem aethera_zero_owner_rejected (st : ContractState) :
    aetheraAcceptOwner st 0 = none := by
  simp [aetheraAcceptOwner]
end LeanVerify
