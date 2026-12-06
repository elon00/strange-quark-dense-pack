import LeanVerify.Security
namespace LeanVerify
theorem strange_quark_dense_pack_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : strange_quark_dense_packMint st amt val = some st') :
    st'.totalSupply <= strange_quark_dense_packMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold strange_quark_dense_packMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem strange_quark_dense_pack_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : strange_quark_dense_packMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold strange_quark_dense_packMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
