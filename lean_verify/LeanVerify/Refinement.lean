import LeanVerify.Correctness
namespace LeanVerify
def aetheraInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aetheraMint aetheraInit 2 (2 * aetheraUnitCostWei)).isSome = true := by decide
example : aetheraMint { aetheraInit with locked := 2 } 1 aetheraUnitCostWei = none := by decide
example : aetheraAcceptOwner aetheraInit 0 = none := by decide
end LeanVerify
