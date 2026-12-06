import LeanVerify.Correctness
namespace LeanVerify
def somnia_latency_benchmark_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (somnia_latency_benchmark_aiMint somnia_latency_benchmark_aiInit 2 (2 * somnia_latency_benchmark_aiUnitCostWei)).isSome = true := by decide
example : somnia_latency_benchmark_aiMint { somnia_latency_benchmark_aiInit with locked := 2 } 1 somnia_latency_benchmark_aiUnitCostWei = none := by decide
example : somnia_latency_benchmark_aiAcceptOwner somnia_latency_benchmark_aiInit 0 = none := by decide
end LeanVerify
