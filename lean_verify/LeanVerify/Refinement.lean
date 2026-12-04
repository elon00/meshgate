import LeanVerify.Correctness
namespace LeanVerify
def meshgateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (meshgateMint meshgateInit 2 (2 * meshgateUnitCostWei)).isSome = true := by decide
example : meshgateMint { meshgateInit with locked := 2 } 1 meshgateUnitCostWei = none := by decide
example : meshgateAcceptOwner meshgateInit 0 = none := by decide
end LeanVerify
