-- Grounded in creek (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def creekUnitCostWei : Nat := 1
def creekMaxCap : Nat := 10000
def creekDecimals : Nat := 9
inductive CreekErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
