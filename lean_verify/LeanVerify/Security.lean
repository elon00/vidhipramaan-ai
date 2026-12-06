import LeanVerify.Invariants
namespace LeanVerify
theorem vidhipramaan_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : vidhipramaan_aiExecute st n c sig = none := by
  simp [vidhipramaan_aiExecute, hP]

theorem vidhipramaan_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    vidhipramaan_aiExecute st n c false = none := by
  simp [vidhipramaan_aiExecute]

theorem vidhipramaan_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : vidhipramaan_aiExecute st n c sig = none := by
  unfold vidhipramaan_aiExecute
  rw [hSeen]
  simp
end LeanVerify
