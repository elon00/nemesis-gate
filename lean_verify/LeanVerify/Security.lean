import LeanVerify.Invariants
namespace LeanVerify
theorem nemesis_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nemesis_gateMint st amt val = none := by
  simp [nemesis_gateMint, hLock]

theorem nemesis_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nemesis_gateUnitCostWei) : nemesis_gateMint st amt val = none := by
  unfold nemesis_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem nemesis_gate_zero_owner_rejected (st : ContractState) :
    nemesis_gateAcceptOwner st 0 = none := by
  simp [nemesis_gateAcceptOwner]
end LeanVerify
