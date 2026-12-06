import LeanVerify.Invariants
namespace LeanVerify
theorem gorilla_monolithic_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gorilla_monolithic_engineMint st amt val = none := by
  simp [gorilla_monolithic_engineMint, hLock]

theorem gorilla_monolithic_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gorilla_monolithic_engineUnitCostWei) : gorilla_monolithic_engineMint st amt val = none := by
  unfold gorilla_monolithic_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem gorilla_monolithic_engine_zero_owner_rejected (st : ContractState) :
    gorilla_monolithic_engineAcceptOwner st 0 = none := by
  simp [gorilla_monolithic_engineAcceptOwner]
end LeanVerify
