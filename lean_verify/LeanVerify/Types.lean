-- Grounded in storegate-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def storegate_runUnitCostWei : Nat := 100000
def storegate_runMaxCap : Nat := 10000
def storegate_runDecimals : Nat := 18
inductive StoregateRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
