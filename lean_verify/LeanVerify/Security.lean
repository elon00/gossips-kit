import LeanVerify.Invariants
namespace LeanVerify
theorem gossips_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gossips_kitMint st amt val = none := by
  simp [gossips_kitMint, hLock]

theorem gossips_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gossips_kitUnitCostWei) : gossips_kitMint st amt val = none := by
  unfold gossips_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem gossips_kit_zero_owner_rejected (st : ContractState) :
    gossips_kitAcceptOwner st 0 = none := by
  simp [gossips_kitAcceptOwner]
end LeanVerify
