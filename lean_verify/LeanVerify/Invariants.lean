import LeanVerify.Transitions
namespace LeanVerify
def chloroplast_solar_energySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chloroplast_solar_energyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
