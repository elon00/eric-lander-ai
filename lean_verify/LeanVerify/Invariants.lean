import LeanVerify.Transitions
namespace LeanVerify
def eric_lander_aiCurvePrice (supply : Nat) : Nat :=
  eric_lander_aiInitialPrice + eric_lander_aiSlope * supply
end LeanVerify
