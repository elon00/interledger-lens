import LeanVerify.Transitions
namespace LeanVerify
def interledger_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= interledger_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
