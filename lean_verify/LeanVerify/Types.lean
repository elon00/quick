-- Grounded in quick (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def quickUnitCostWei : Nat := 1
def quickMaxCap : Nat := 10000
def quickDecimals : Nat := 9
inductive QuickErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
