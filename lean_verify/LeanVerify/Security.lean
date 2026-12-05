import LeanVerify.Invariants
namespace LeanVerify
theorem interledger_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : interledger_lensMint st amt val = none := by
  simp [interledger_lensMint, hLock]

theorem interledger_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * interledger_lensUnitCostWei) : interledger_lensMint st amt val = none := by
  unfold interledger_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem interledger_lens_zero_owner_rejected (st : ContractState) :
    interledger_lensAcceptOwner st 0 = none := by
  simp [interledger_lensAcceptOwner]
end LeanVerify
