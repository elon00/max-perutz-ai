import LeanVerify.Transitions
namespace LeanVerify
def max_perutz_aiCurvePrice (supply : Nat) : Nat :=
  max_perutz_aiInitialPrice + max_perutz_aiSlope * supply
end LeanVerify
