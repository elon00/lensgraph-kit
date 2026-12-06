-- Grounded in lensgraph-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lensgraph_kitUnitCostWei : Nat := 100000
def lensgraph_kitMaxCap : Nat := 10000
def lensgraph_kitDecimals : Nat := 18
inductive LensgraphKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
