-- Grounded in somnia-latency-benchmark-ai (contracts/SOMLATProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def somnia_latency_benchmark_aiUnitCostWei : Nat := 100000
def somnia_latency_benchmark_aiMaxCap : Nat := 10000
def somnia_latency_benchmark_aiDecimals : Nat := 9
inductive SomniaLatencyBenchmarkAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
