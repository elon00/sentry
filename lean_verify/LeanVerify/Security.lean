import LeanVerify.Invariants
namespace LeanVerify
theorem sentry_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sentryMint st amt val = none := by
  simp [sentryMint, hLock]

theorem sentry_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sentryUnitCostWei) : sentryMint st amt val = none := by
  unfold sentryMint
  simp [Nat.not_le_of_lt hUnder]

theorem sentry_zero_owner_rejected (st : ContractState) :
    sentryAcceptOwner st 0 = none := by
  simp [sentryAcceptOwner]
end LeanVerify
