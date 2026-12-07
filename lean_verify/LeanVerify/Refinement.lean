import LeanVerify.Correctness
namespace LeanVerify
def chloroplast_solar_energyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (chloroplast_solar_energyMint chloroplast_solar_energyInit 2 (2 * chloroplast_solar_energyUnitCostWei)).isSome = true := by decide
example : chloroplast_solar_energyMint { chloroplast_solar_energyInit with locked := 2 } 1 chloroplast_solar_energyUnitCostWei = none := by decide
example : chloroplast_solar_energyAcceptOwner chloroplast_solar_energyInit 0 = none := by decide
end LeanVerify
