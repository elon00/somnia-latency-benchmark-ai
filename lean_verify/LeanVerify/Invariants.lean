import LeanVerify.Transitions
namespace LeanVerify
def somnia_latency_benchmark_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_latency_benchmark_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
