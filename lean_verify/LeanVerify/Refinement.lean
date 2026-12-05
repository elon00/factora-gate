import LeanVerify.Correctness
namespace LeanVerify
def factora_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (factora_gateMint factora_gateInit 2 (2 * factora_gateUnitCostWei)).isSome = true := by decide
example : factora_gateMint { factora_gateInit with locked := 2 } 1 factora_gateUnitCostWei = none := by decide
example : factora_gateAcceptOwner factora_gateInit 0 = none := by decide
end LeanVerify
