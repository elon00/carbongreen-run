-- Grounded in carbongreen-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def carbongreen_runUnitCostWei : Nat := 100000
def carbongreen_runMaxCap : Nat := 10000
def carbongreen_runDecimals : Nat := 18
inductive CarbongreenRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
