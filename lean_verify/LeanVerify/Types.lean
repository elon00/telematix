-- Grounded in telematix (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def telematixUnitCostWei : Nat := 100000
def telematixMaxCap : Nat := 10000
def telematixDecimals : Nat := 18
inductive TelematixErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
