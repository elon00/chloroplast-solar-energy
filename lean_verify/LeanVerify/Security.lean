import LeanVerify.Invariants
namespace LeanVerify
theorem chloroplast_solar_energy_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : chloroplast_solar_energyMint st amt val = none := by
  simp [chloroplast_solar_energyMint, hLock]

theorem chloroplast_solar_energy_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * chloroplast_solar_energyUnitCostWei) : chloroplast_solar_energyMint st amt val = none := by
  unfold chloroplast_solar_energyMint
  simp [Nat.not_le_of_lt hUnder]

theorem chloroplast_solar_energy_zero_owner_rejected (st : ContractState) :
    chloroplast_solar_energyAcceptOwner st 0 = none := by
  simp [chloroplast_solar_energyAcceptOwner]
end LeanVerify
