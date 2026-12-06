import LeanVerify.State
namespace LeanVerify
def gorilla_monolithic_engineMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * gorilla_monolithic_engineUnitCostWei then none
  else if st.totalSupply + amount > gorilla_monolithic_engineMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def gorilla_monolithic_engineAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
