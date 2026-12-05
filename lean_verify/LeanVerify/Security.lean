import LeanVerify.Invariants
namespace LeanVerify
theorem factora_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : factora_gateMint st amt val = none := by
  simp [factora_gateMint, hLock]

theorem factora_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * factora_gateUnitCostWei) : factora_gateMint st amt val = none := by
  unfold factora_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem factora_gate_zero_owner_rejected (st : ContractState) :
    factora_gateAcceptOwner st 0 = none := by
  simp [factora_gateAcceptOwner]
end LeanVerify
