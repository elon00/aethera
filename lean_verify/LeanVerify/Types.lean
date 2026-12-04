-- Grounded in aethera (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aetheraUnitCostWei : Nat := 1
def aetheraMaxCap : Nat := 10000
def aetheraDecimals : Nat := 9
inductive AetheraErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
