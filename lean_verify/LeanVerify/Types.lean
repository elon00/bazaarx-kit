-- Grounded in bazaarx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bazaarx_kitUnitCostWei : Nat := 100000
def bazaarx_kitMaxCap : Nat := 10000
def bazaarx_kitDecimals : Nat := 18
inductive BazaarxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
