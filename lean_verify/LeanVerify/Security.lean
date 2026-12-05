import LeanVerify.Invariants
namespace LeanVerify
theorem eigenmesh_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : eigenmesh_gateMint st amt val = none := by
  simp [eigenmesh_gateMint, hLock]

theorem eigenmesh_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * eigenmesh_gateUnitCostWei) : eigenmesh_gateMint st amt val = none := by
  unfold eigenmesh_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem eigenmesh_gate_zero_owner_rejected (st : ContractState) :
    eigenmesh_gateAcceptOwner st 0 = none := by
  simp [eigenmesh_gateAcceptOwner]
end LeanVerify
