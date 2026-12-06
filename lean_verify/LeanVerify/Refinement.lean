import LeanVerify.Correctness
namespace LeanVerify
def sir_peter_mansfield_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (sir_peter_mansfield_aiDisburse sir_peter_mansfield_aiInitReserve 7 200).isSome = true := by decide
example : sir_peter_mansfield_aiDisburse sir_peter_mansfield_aiInitReserve 9 200 = none := by decide
example : sir_peter_mansfield_aiDisburse sir_peter_mansfield_aiInitReserve 7 600 = none := by decide
end LeanVerify
