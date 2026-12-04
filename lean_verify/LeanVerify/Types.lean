-- Grounded in eprom (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def epromUnitCostWei : Nat := 1
def epromMaxCap : Nat := 10000
def epromDecimals : Nat := 9
inductive EpromErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
