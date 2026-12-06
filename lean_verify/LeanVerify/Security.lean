import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_latency_benchmark_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_latency_benchmark_aiMint st amt val = none := by
  simp [somnia_latency_benchmark_aiMint, hLock]

theorem somnia_latency_benchmark_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_latency_benchmark_aiUnitCostWei) : somnia_latency_benchmark_aiMint st amt val = none := by
  unfold somnia_latency_benchmark_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_latency_benchmark_ai_zero_owner_rejected (st : ContractState) :
    somnia_latency_benchmark_aiAcceptOwner st 0 = none := by
  simp [somnia_latency_benchmark_aiAcceptOwner]
end LeanVerify
