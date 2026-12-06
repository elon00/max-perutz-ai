import LeanVerify.Correctness
namespace LeanVerify
def max_perutz_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (max_perutz_aiDisburse max_perutz_aiInitReserve 7 200).isSome = true := by decide
example : max_perutz_aiDisburse max_perutz_aiInitReserve 9 200 = none := by decide
example : max_perutz_aiDisburse max_perutz_aiInitReserve 7 600 = none := by decide
end LeanVerify
