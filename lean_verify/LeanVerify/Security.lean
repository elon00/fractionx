import LeanVerify.Invariants
namespace LeanVerify
theorem fractionx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fractionxMint st amt val = none := by
  simp [fractionxMint, hLock]

theorem fractionx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fractionxUnitCostWei) : fractionxMint st amt val = none := by
  unfold fractionxMint
  simp [Nat.not_le_of_lt hUnder]

theorem fractionx_zero_owner_rejected (st : ContractState) :
    fractionxAcceptOwner st 0 = none := by
  simp [fractionxAcceptOwner]
end LeanVerify
