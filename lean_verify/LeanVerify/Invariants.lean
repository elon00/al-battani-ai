import LeanVerify.Transitions
namespace LeanVerify
def al_battani_aiCurvePrice (supply : Nat) : Nat :=
  al_battani_aiInitialPrice + al_battani_aiSlope * supply
end LeanVerify
