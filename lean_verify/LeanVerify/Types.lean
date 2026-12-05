-- Grounded in gossips-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gossips_kitUnitCostWei : Nat := 100000
def gossips_kitMaxCap : Nat := 10000
def gossips_kitDecimals : Nat := 18
inductive GossipsKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
