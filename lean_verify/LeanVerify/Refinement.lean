import LeanVerify.Correctness
namespace LeanVerify
def nemesis_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nemesis_gateMint nemesis_gateInit 2 (2 * nemesis_gateUnitCostWei)).isSome = true := by decide
example : nemesis_gateMint { nemesis_gateInit with locked := 2 } 1 nemesis_gateUnitCostWei = none := by decide
example : nemesis_gateAcceptOwner nemesis_gateInit 0 = none := by decide
end LeanVerify
