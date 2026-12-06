import LeanVerify.Correctness
namespace LeanVerify
def veris_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (veris_gateMint veris_gateInit 2 (2 * veris_gateUnitCostWei)).isSome = true := by decide
example : veris_gateMint { veris_gateInit with locked := 2 } 1 veris_gateUnitCostWei = none := by decide
example : veris_gateAcceptOwner veris_gateInit 0 = none := by decide
end LeanVerify
