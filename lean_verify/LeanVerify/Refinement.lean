import LeanVerify.Correctness
namespace LeanVerify
def gorilla_monolithic_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gorilla_monolithic_engineMint gorilla_monolithic_engineInit 2 (2 * gorilla_monolithic_engineUnitCostWei)).isSome = true := by decide
example : gorilla_monolithic_engineMint { gorilla_monolithic_engineInit with locked := 2 } 1 gorilla_monolithic_engineUnitCostWei = none := by decide
example : gorilla_monolithic_engineAcceptOwner gorilla_monolithic_engineInit 0 = none := by decide
end LeanVerify
