-- Grounded in trackx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def trackxUnitCostWei : Nat := 1
def trackxMaxCap : Nat := 10000
def trackxDecimals : Nat := 9
inductive TrackxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
