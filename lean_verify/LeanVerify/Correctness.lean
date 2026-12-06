import LeanVerify.Security
namespace LeanVerify
theorem gorilla_monolithic_engine_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : gorilla_monolithic_engineMint st amt val = some st') :
    st'.totalSupply <= gorilla_monolithic_engineMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold gorilla_monolithic_engineMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem gorilla_monolithic_engine_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : gorilla_monolithic_engineMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold gorilla_monolithic_engineMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
