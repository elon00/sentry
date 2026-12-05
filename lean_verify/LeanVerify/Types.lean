-- Grounded in sentry (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sentryUnitCostWei : Nat := 1
def sentryMaxCap : Nat := 10000
def sentryDecimals : Nat := 9
inductive SentryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
