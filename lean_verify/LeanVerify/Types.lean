-- Grounded in fractionx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fractionxUnitCostWei : Nat := 100000
def fractionxMaxCap : Nat := 10000
def fractionxDecimals : Nat := 18
inductive FractionxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
