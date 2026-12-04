-- Grounded in arenax (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def arenaxUnitCostWei : Nat := 1
def arenaxMaxCap : Nat := 10000
def arenaxDecimals : Nat := 9
inductive ArenaxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
