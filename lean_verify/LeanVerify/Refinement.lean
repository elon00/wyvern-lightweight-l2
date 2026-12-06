import LeanVerify.Correctness
namespace LeanVerify
def wyvern_lightweight_l2Init : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (wyvern_lightweight_l2Mint wyvern_lightweight_l2Init 2 (2 * wyvern_lightweight_l2UnitCostWei)).isSome = true := by decide
example : wyvern_lightweight_l2Mint { wyvern_lightweight_l2Init with locked := 2 } 1 wyvern_lightweight_l2UnitCostWei = none := by decide
example : wyvern_lightweight_l2AcceptOwner wyvern_lightweight_l2Init 0 = none := by decide
end LeanVerify
