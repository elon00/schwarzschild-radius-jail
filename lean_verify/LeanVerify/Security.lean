import LeanVerify.Invariants
namespace LeanVerify
theorem schwarzschild_radius_jail_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : schwarzschild_radius_jailMint st amt val = none := by
  simp [schwarzschild_radius_jailMint, hLock]

theorem schwarzschild_radius_jail_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * schwarzschild_radius_jailUnitCostWei) : schwarzschild_radius_jailMint st amt val = none := by
  unfold schwarzschild_radius_jailMint
  simp [Nat.not_le_of_lt hUnder]

theorem schwarzschild_radius_jail_zero_owner_rejected (st : ContractState) :
    schwarzschild_radius_jailAcceptOwner st 0 = none := by
  simp [schwarzschild_radius_jailAcceptOwner]
end LeanVerify
