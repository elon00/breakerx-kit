import LeanVerify.State
namespace LeanVerify
def breakerx_kitMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * breakerx_kitUnitCostWei then none
  else if st.totalSupply + amount > breakerx_kitMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def breakerx_kitAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
