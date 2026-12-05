-- Grounded in interledger-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def interledger_lensUnitCostWei : Nat := 100000
def interledger_lensMaxCap : Nat := 10000
def interledger_lensDecimals : Nat := 18
inductive InterledgerLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
