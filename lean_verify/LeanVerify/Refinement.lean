import LeanVerify.Correctness
namespace LeanVerify
def frederick_sanger_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (frederick_sanger_aiDisburse frederick_sanger_aiInitReserve 7 200).isSome = true := by decide
example : frederick_sanger_aiDisburse frederick_sanger_aiInitReserve 9 200 = none := by decide
example : frederick_sanger_aiDisburse frederick_sanger_aiInitReserve 7 600 = none := by decide
end LeanVerify
