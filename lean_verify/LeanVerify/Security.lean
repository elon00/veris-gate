import LeanVerify.Invariants
namespace LeanVerify
theorem veris_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : veris_gateMint st amt val = none := by
  simp [veris_gateMint, hLock]

theorem veris_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * veris_gateUnitCostWei) : veris_gateMint st amt val = none := by
  unfold veris_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem veris_gate_zero_owner_rejected (st : ContractState) :
    veris_gateAcceptOwner st 0 = none := by
  simp [veris_gateAcceptOwner]
end LeanVerify
