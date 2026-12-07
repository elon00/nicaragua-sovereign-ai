import LeanVerify.Invariants
namespace LeanVerify
theorem nicaragua_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : nicaragua_sovereign_aiExecute st n c sig = none := by
  simp [nicaragua_sovereign_aiExecute, hP]

theorem nicaragua_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    nicaragua_sovereign_aiExecute st n c false = none := by
  simp [nicaragua_sovereign_aiExecute]

theorem nicaragua_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : nicaragua_sovereign_aiExecute st n c sig = none := by
  unfold nicaragua_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
