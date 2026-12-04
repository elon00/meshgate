-- Grounded in meshgate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def meshgateUnitCostWei : Nat := 100000
def meshgateMaxCap : Nat := 10000
def meshgateDecimals : Nat := 18
inductive MeshgateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
