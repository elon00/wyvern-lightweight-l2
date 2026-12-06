import LeanVerify.Invariants
namespace LeanVerify
theorem wyvern_lightweight_l2_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : wyvern_lightweight_l2Mint st amt val = none := by
  simp [wyvern_lightweight_l2Mint, hLock]

theorem wyvern_lightweight_l2_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * wyvern_lightweight_l2UnitCostWei) : wyvern_lightweight_l2Mint st amt val = none := by
  unfold wyvern_lightweight_l2Mint
  simp [Nat.not_le_of_lt hUnder]

theorem wyvern_lightweight_l2_zero_owner_rejected (st : ContractState) :
    wyvern_lightweight_l2AcceptOwner st 0 = none := by
  simp [wyvern_lightweight_l2AcceptOwner]
end LeanVerify
