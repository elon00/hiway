import LeanVerify.Invariants
namespace LeanVerify
theorem hiway_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hiwayMint st amt val = none := by
  simp [hiwayMint, hLock]

theorem hiway_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hiwayUnitCostWei) : hiwayMint st amt val = none := by
  unfold hiwayMint
  simp [Nat.not_le_of_lt hUnder]

theorem hiway_zero_owner_rejected (st : ContractState) :
    hiwayAcceptOwner st 0 = none := by
  simp [hiwayAcceptOwner]
end LeanVerify
