-- Grounded in nautilus-spiral-crypto (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nautilus_spiral_cryptoUnitCostWei : Nat := 100000
def nautilus_spiral_cryptoMaxCap : Nat := 10000
def nautilus_spiral_cryptoDecimals : Nat := 18
inductive NautilusSpiralCryptoErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
