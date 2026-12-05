import LeanVerify.Invariants
namespace LeanVerify
theorem partitionx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : partitionx_gateMint st amt val = none := by
  simp [partitionx_gateMint, hLock]

theorem partitionx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * partitionx_gateUnitCostWei) : partitionx_gateMint st amt val = none := by
  unfold partitionx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem partitionx_gate_zero_owner_rejected (st : ContractState) :
    partitionx_gateAcceptOwner st 0 = none := by
  simp [partitionx_gateAcceptOwner]
end LeanVerify
