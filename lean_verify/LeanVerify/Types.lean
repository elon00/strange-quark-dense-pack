-- Grounded in strange-quark-dense-pack (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def strange_quark_dense_packUnitCostWei : Nat := 100000
def strange_quark_dense_packMaxCap : Nat := 10000
def strange_quark_dense_packDecimals : Nat := 18
inductive StrangeQuarkDensePackErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
