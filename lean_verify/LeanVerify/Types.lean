-- Grounded in breakerx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def breakerx_kitUnitCostWei : Nat := 100000
def breakerx_kitMaxCap : Nat := 10000
def breakerx_kitDecimals : Nat := 18
inductive BreakerxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
