-- Grounded in z3proof (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def z3proofUnitCostWei : Nat := 100000
def z3proofMaxCap : Nat := 10000
def z3proofDecimals : Nat := 18
inductive Z3ProofErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
