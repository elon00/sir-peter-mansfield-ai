import LeanVerify.Transitions
namespace LeanVerify
def sir_peter_mansfield_aiCurvePrice (supply : Nat) : Nat :=
  sir_peter_mansfield_aiInitialPrice + sir_peter_mansfield_aiSlope * supply
end LeanVerify
