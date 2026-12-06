-- Grounded in gorilla-monolithic-engine (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gorilla_monolithic_engineUnitCostWei : Nat := 100000
def gorilla_monolithic_engineMaxCap : Nat := 10000
def gorilla_monolithic_engineDecimals : Nat := 18
inductive GorillaMonolithicEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
