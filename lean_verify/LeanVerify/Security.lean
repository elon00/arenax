import LeanVerify.Invariants
namespace LeanVerify
theorem arenax_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : arenaxMint st amt val = none := by
  simp [arenaxMint, hLock]

theorem arenax_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * arenaxUnitCostWei) : arenaxMint st amt val = none := by
  unfold arenaxMint
  simp [Nat.not_le_of_lt hUnder]

theorem arenax_zero_owner_rejected (st : ContractState) :
    arenaxAcceptOwner st 0 = none := by
  simp [arenaxAcceptOwner]
end LeanVerify
