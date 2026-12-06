import LeanVerify.Transitions
namespace LeanVerify
def nautilus_spiral_cryptoSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nautilus_spiral_cryptoMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
