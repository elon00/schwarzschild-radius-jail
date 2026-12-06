import LeanVerify.Correctness
namespace LeanVerify
def schwarzschild_radius_jailInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (schwarzschild_radius_jailMint schwarzschild_radius_jailInit 2 (2 * schwarzschild_radius_jailUnitCostWei)).isSome = true := by decide
example : schwarzschild_radius_jailMint { schwarzschild_radius_jailInit with locked := 2 } 1 schwarzschild_radius_jailUnitCostWei = none := by decide
example : schwarzschild_radius_jailAcceptOwner schwarzschild_radius_jailInit 0 = none := by decide
end LeanVerify
