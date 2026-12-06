import LeanVerify.Correctness
namespace LeanVerify
def strange_quark_dense_packInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (strange_quark_dense_packMint strange_quark_dense_packInit 2 (2 * strange_quark_dense_packUnitCostWei)).isSome = true := by decide
example : strange_quark_dense_packMint { strange_quark_dense_packInit with locked := 2 } 1 strange_quark_dense_packUnitCostWei = none := by decide
example : strange_quark_dense_packAcceptOwner strange_quark_dense_packInit 0 = none := by decide
end LeanVerify
