import LeanVerify.Invariants
namespace LeanVerify
theorem devgate_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : devgate_gateMint st amt val = none := by
  simp [devgate_gateMint, hLock]

theorem devgate_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * devgate_gateUnitCostWei) : devgate_gateMint st amt val = none := by
  unfold devgate_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem devgate_gate_zero_owner_rejected (st : ContractState) :
    devgate_gateAcceptOwner st 0 = none := by
  simp [devgate_gateAcceptOwner]
end LeanVerify
