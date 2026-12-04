import LeanVerify.Invariants
namespace LeanVerify
theorem meshgate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : meshgateMint st amt val = none := by
  simp [meshgateMint, hLock]

theorem meshgate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * meshgateUnitCostWei) : meshgateMint st amt val = none := by
  unfold meshgateMint
  simp [Nat.not_le_of_lt hUnder]

theorem meshgate_zero_owner_rejected (st : ContractState) :
    meshgateAcceptOwner st 0 = none := by
  simp [meshgateAcceptOwner]
end LeanVerify
