-- Grounded in hiway (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hiwayUnitCostWei : Nat := 1
def hiwayMaxCap : Nat := 10000
def hiwayDecimals : Nat := 9
inductive HiwayErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
