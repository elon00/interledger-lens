import LeanVerify.Correctness
namespace LeanVerify
def interledger_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (interledger_lensMint interledger_lensInit 2 (2 * interledger_lensUnitCostWei)).isSome = true := by decide
example : interledger_lensMint { interledger_lensInit with locked := 2 } 1 interledger_lensUnitCostWei = none := by decide
example : interledger_lensAcceptOwner interledger_lensInit 0 = none := by decide
end LeanVerify
