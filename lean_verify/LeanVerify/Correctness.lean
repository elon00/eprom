import LeanVerify.Security
namespace LeanVerify
theorem eprom_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : epromMint st amt val = some st') :
    st'.totalSupply <= epromMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold epromMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem eprom_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : epromMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold epromMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
