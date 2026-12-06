import LeanVerify.State
namespace LeanVerify
def schwarzschild_radius_jailMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * schwarzschild_radius_jailUnitCostWei then none
  else if st.totalSupply + amount > schwarzschild_radius_jailMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def schwarzschild_radius_jailAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
