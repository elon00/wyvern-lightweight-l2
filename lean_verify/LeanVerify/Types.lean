-- Grounded in wyvern-lightweight-l2 (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wyvern_lightweight_l2UnitCostWei : Nat := 100000
def wyvern_lightweight_l2MaxCap : Nat := 10000
def wyvern_lightweight_l2Decimals : Nat := 18
inductive WyvernLightweightL2Err where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
