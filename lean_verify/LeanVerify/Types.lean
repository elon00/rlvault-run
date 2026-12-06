-- Grounded in rlvault-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rlvault_runUnitCostWei : Nat := 100000
def rlvault_runMaxCap : Nat := 10000
def rlvault_runDecimals : Nat := 18
inductive RlvaultRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
