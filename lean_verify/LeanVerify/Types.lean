-- Grounded in poolx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def poolxUnitCostWei : Nat := 1
def poolxMaxCap : Nat := 10000
def poolxDecimals : Nat := 9
inductive PoolxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
