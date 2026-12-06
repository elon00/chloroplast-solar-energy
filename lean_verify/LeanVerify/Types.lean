-- Grounded in chloroplast-solar-energy (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chloroplast_solar_energyUnitCostWei : Nat := 100000
def chloroplast_solar_energyMaxCap : Nat := 10000
def chloroplast_solar_energyDecimals : Nat := 18
inductive ChloroplastSolarEnergyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
