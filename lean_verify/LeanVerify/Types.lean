-- Grounded in breakerx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def breakerx_lensUnitCostWei : Nat := 100000
def breakerx_lensMaxCap : Nat := 10000
def breakerx_lensDecimals : Nat := 18
inductive BreakerxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
