import LeanVerify.Security
namespace LeanVerify
theorem schwarzschild_radius_jail_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : schwarzschild_radius_jailMint st amt val = some st') :
    st'.totalSupply <= schwarzschild_radius_jailMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold schwarzschild_radius_jailMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem schwarzschild_radius_jail_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : schwarzschild_radius_jailMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold schwarzschild_radius_jailMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
