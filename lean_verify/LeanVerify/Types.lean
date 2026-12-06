-- Grounded in schwarzschild-radius-jail (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def schwarzschild_radius_jailUnitCostWei : Nat := 100000
def schwarzschild_radius_jailMaxCap : Nat := 10000
def schwarzschild_radius_jailDecimals : Nat := 18
inductive SchwarzschildRadiusJailErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
