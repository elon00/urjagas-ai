import LeanVerify.Correctness
namespace LeanVerify
def urjagas_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (urjagas_aiExecute urjagas_aiInitNode 101 5 true).isSome = true := by decide
example : urjagas_aiExecute urjagas_aiInitNode 101 5 false = none := by decide
example : urjagas_aiExecute { urjagas_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
