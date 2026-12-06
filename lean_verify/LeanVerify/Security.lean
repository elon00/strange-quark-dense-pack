import LeanVerify.Invariants
namespace LeanVerify
theorem strange_quark_dense_pack_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : strange_quark_dense_packMint st amt val = none := by
  simp [strange_quark_dense_packMint, hLock]

theorem strange_quark_dense_pack_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * strange_quark_dense_packUnitCostWei) : strange_quark_dense_packMint st amt val = none := by
  unfold strange_quark_dense_packMint
  simp [Nat.not_le_of_lt hUnder]

theorem strange_quark_dense_pack_zero_owner_rejected (st : ContractState) :
    strange_quark_dense_packAcceptOwner st 0 = none := by
  simp [strange_quark_dense_packAcceptOwner]
end LeanVerify
