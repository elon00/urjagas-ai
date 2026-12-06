import LeanVerify.Invariants
namespace LeanVerify
theorem urjagas_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : urjagas_aiExecute st n c sig = none := by
  simp [urjagas_aiExecute, hP]

theorem urjagas_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    urjagas_aiExecute st n c false = none := by
  simp [urjagas_aiExecute]

theorem urjagas_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : urjagas_aiExecute st n c sig = none := by
  unfold urjagas_aiExecute
  rw [hSeen]
  simp
end LeanVerify
