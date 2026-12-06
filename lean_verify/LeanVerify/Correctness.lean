import LeanVerify.Security
namespace LeanVerify
theorem wyvern_lightweight_l2_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : wyvern_lightweight_l2Mint st amt val = some st') :
    st'.totalSupply <= wyvern_lightweight_l2MaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold wyvern_lightweight_l2Mint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem wyvern_lightweight_l2_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : wyvern_lightweight_l2Mint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold wyvern_lightweight_l2Mint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
