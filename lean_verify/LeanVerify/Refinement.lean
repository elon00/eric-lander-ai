import LeanVerify.Correctness
namespace LeanVerify
def eric_lander_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (eric_lander_aiDisburse eric_lander_aiInitReserve 7 200).isSome = true := by decide
example : eric_lander_aiDisburse eric_lander_aiInitReserve 9 200 = none := by decide
example : eric_lander_aiDisburse eric_lander_aiInitReserve 7 600 = none := by decide
end LeanVerify
