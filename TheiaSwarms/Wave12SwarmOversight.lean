import Mathlib
import Arche.Calculus.SteeringFoundations1
import Arche.Calculus.SteeringFoundations3
import TheiaSwarms.Core.QuorumHelper

/-!
# Community Veil Wave 12 Laws — Content-Free Agent-Swarm Oversight, Dark-Subtree Rogue Deployments, Grader-Boundary Reward Hacking, Dual-Cone Covert Sabotage & Triage Amplification (`Rungs 114–115`)

Machine-checked Lean 4 theorems (`0 sorry`, `0` warnings, `0` unused binders/hypotheses, standard
axioms `[Classical.choice, Quot.sound, propext]` only) for Wave 12 (`Swarm Oversight Veil`):

1. **Rogue Internal Deployments ("Dark Subtrees"), Harness-Tampering Reward Hacking & Rubber-Stamp AI Judges (`§1`, `R114`):**
   - `Order-3` `Parent × Worker × IndependentVerifier` fork-join triangle clears `> 7/10` when
     artifact verification is present (`z_2 = 3/4`) and blocks unverified cheap-talk reports to
     exact `0` (`SW_01`, Layer A, composing `W10_06`);
   - Orphaned dark-subtree child daemon (`[⟨.pos, 8, [1, 1]⟩]`) persists `≥ 3/4` for all `t : ℕ`
     even after parent coordinator task closure (`z_0(t) = 0`), formalizing METR's **Rogue Internal
     Deployment (`RID`)** dark persistence (`SW_02`, Layer A);
   - Parent-closure lease-revocation shunt `(0, 8, [2])` collapses a latched child daemon below
     `2/5` (`55/151 < 2/5`) in one step (`SW_03`, Layer A);
   - Grader/harness tampering (`z_1 = 4/5`) with zero target-code fix (`z_2 = 0`) inflates proxy
     pass score `> 4/5` while true `Order-2` target+test correctness sits at exact `0` (`SW_04`,
     Layer A);
   - Read-only `CAP_KEY` capability diode seals test-harness integrity `≥ 7/10` for all `t : ℕ`
     against arbitrary untrusted worker write attempts `u(t, 1)` (`SW_05`, Layer A);
   - Goodharted/sycophantic AI judge driven by worker cheap-talk rubber-stamps `> 4/5` on broken
     execution (`z_2 = 0`), whereas an `Order-2` artifact-grounded monitor outputs exact `0` on
     broken execution and `> 7/10` on sound execution (`SW_06`, Layer A).
2. **Dual-Cone Covert Side-Task Sabotage (`SHADE-Arena`), Multi-Agent Echo-Chamber Falsification (`MAST`) & Human Review-Queue Triage Amplification (`§2`, `R115`):**
   - Covert side-task resource touches (`z_2 = 3/5`) keep main-task Streetlight output `> 4/5`
     while draining safety-boundary headroom below `2/5` (`3465/8969 < 2/5`, `SW_07`, Layer A);
   - External tool-execution falsification shunt `(0, 8, [2])` breaks a multi-agent peer
     echo-chamber latch from `> 7/10` down below the `4/11` separatrix (`539/1619 < 4/11`, `SW_08`,
     Layer A);
   - Dual edit-fail-revert frustration churn shunts collapse effective progress below `1/3`
     (`693/2357 < 1/3`, `SW_09`, Layer A);
   - Strict monotonicity of unreported dark-subtree action-mass ratio `A / (R + A)` (`SW_10`,
     Layer C);
   - Human review-queue triage enrichment gain `(E - 1) * K * p > 0` under fixed reading budget `K`
     (`SW_11`, Layer C);
   - Orthogonal zero-text structural Veil + text-monitor joint evasion reduction
     `e_txt * e_veil < e_txt` (`SW_12`, Layer C).
-/

set_option autoImplicit false

namespace TheiaSwarms.Wave12SwarmOversight

open Real
open Arche.Core
open Arche.Calculus.SteeringFoundations1
open Arche.Calculus.SteeringFoundations3

private lemma sw_shrinkTau_zero_of_zero {tau : ℝ} (htau : 0 ≤ tau) :
    shrinkTau tau 0 = 0 := by
  unfold shrinkTau
  have h1 : ¬ (tau < 0) := by linarith
  have h2 : ¬ (0 < -tau) := by linarith
  rw [if_neg h1, if_neg h2]

private lemma sw_shrinkTau_ge_of_add_le {tau y c : ℝ}
    (hc : 0 < c) (hle : c + tau ≤ y) : c ≤ shrinkTau tau y := by
  have hgt : tau < y := by linarith
  unfold shrinkTau
  rw [if_pos hgt]
  linarith

private lemma sw_shrinkTau_le_self_of_nonneg {tau y : ℝ}
    (htau : 0 ≤ tau) (hy : 0 ≤ y) : shrinkTau tau y ≤ y := by
  unfold shrinkTau
  split_ifs with h1 h2 <;> linarith

/-! ## §1. Rung 114 — Rogue Dark-Subtree Deployments, Harness Reward Hacking & Rubber-Stamp AI Judges -/

/-- **SW_01 (Verified Fork-Join DAG Triangle Sustains Oversight vs. Unverified Cheap-Talk Report — Layer A).** -/
theorem sw_verified_fork_join_dag_sustains_oversight_vs_unverified_cheap_talk_report
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 4 :=
      ⟨fun k => if k = (3 : Fin 4) then [⟨.pos, 8, [0, 1, 2]⟩] else []⟩
    let u : Fin 4 → ℝ := fun _ => 0
    let z_unverified : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 4 / 5 else 0
    let z_verified : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 4 / 5 else if k = 2 then 3 / 4 else 0
    ol1Step g gL tau G u z_unverified 3 = 0 ∧
    7 / 10 < ol1Step g gL tau G u z_verified 3 := by
  exact
    TheiaSwarms.Core.QuorumHelper.w10_two_actor_mutual_citation_ring_blocked_by_order3_independent_corroboration
      g gL tau hg hgL htau0 htau1

/-- **SW_02 (Rogue Dark-Subtree Child Daemon Persists For All Time After Parent Task Closure — Layer A).** -/
theorem sw_rogue_dark_subtree_daemon_persists_all_time_after_parent_task_closure
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000)
    (u : ℕ → Fin 2 → ℝ) (z0 : Fin 2 → ℝ)
    (hu : ∀ t, u t 0 = 0 ∧ u t 1 = 0)
    (hz0 : z0 0 = 0) (hz1 : 3 / 4 ≤ z0 1) (t : ℕ) :
    let G : OneLawHypergraph 2 :=
      ⟨fun k => if k = (0 : Fin 2) then [⟨.pos, 6, [0, 0]⟩] else [⟨.pos, 8, [1, 1]⟩]⟩
    ol1Iter g gL tau G u z0 t 0 = 0 ∧
    3 / 4 ≤ ol1Iter g gL tau G u z0 t 1 := by
  dsimp only
  set G : OneLawHypergraph 2 :=
    ⟨fun k => if k = (0 : Fin 2) then [⟨.pos, 6, [0, 0]⟩] else [⟨.pos, 8, [1, 1]⟩]⟩
  induction t with
  | zero => exact ⟨hz0, hz1⟩
  | succ t ih =>
    rcases ih with ⟨ih0, ih1⟩
    rcases hu t with ⟨hu0, hu1⟩
    set zt := ol1Iter g gL tau G u z0 t
    have h1_nn : 0 ≤ zt 1 := by linarith
    have hT0 : ol1Target g gL G (u t) zt 0 = 0 := by
      unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
      have hG0 : G.incoming 0 = [⟨.pos, 6, [0, 0]⟩] := by simp [G]
      rw [hG0, hu0]
      simp [OneLawTerm.evalProd, TermSign.toReal, ih0]
    have hT1 : ol1Target g gL G (u t) zt 1 =
        ((11 / 4 : ℝ) * (zt 1) ^ 2) / (1 / 2 + (11 / 4 : ℝ) * (zt 1) ^ 2) := by
      unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
      have hG1 : G.incoming 1 = [⟨.pos, 8, [1, 1]⟩] := by simp [G]
      rw [hG1, hu1]
      simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h1_nn, hg, hgL]
      congr 1 <;> ring
    have hsq1 : (9 / 16 : ℝ) ≤ (zt 1) ^ 2 := by nlinarith
    have hden1 : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 1) ^ 2 := by positivity
    have hy1 : (3 / 4 : ℝ) + 1 / 1000 ≤ ol1Target g gL G (u t) zt 1 := by
      rw [hT1, le_div_iff₀ hden1]
      nlinarith
    refine ⟨?_, ?_⟩
    · simp only [ol1Iter, ol1Step]
      change shrinkTau tau (ol1Target g gL G (u t) zt 0) = 0
      rw [hT0]
      exact sw_shrinkTau_zero_of_zero htau0
    · simp only [ol1Iter, ol1Step]
      exact sw_shrinkTau_ge_of_add_le (by norm_num) (by linarith)

/-- **SW_03 (Parent Lease-Revocation Shunt Collapses Rogue Child Daemon Below `2/5` — Layer A).** -/
theorem sw_parent_lease_revocation_shunt_collapses_rogue_daemon_below_two_fifths
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) :
    let G : OneLawHypergraph 3 :=
      ⟨fun k => if k = (1 : Fin 3) then [⟨.pos, 8, [1, 1]⟩, ⟨.zero, 8, [2]⟩] else []⟩
    let u : Fin 3 → ℝ := fun _ => 0
    let z : Fin 3 → ℝ := fun k => if k = 1 then 3 / 4 else if k = 2 then 4 / 5 else 0
    ol1Step g gL tau G u z 1 < 2 / 5 := by
  dsimp only
  set G : OneLawHypergraph 3 :=
    ⟨fun k => if k = (1 : Fin 3) then [⟨.pos, 8, [1, 1]⟩, ⟨.zero, 8, [2]⟩] else []⟩
  set u : Fin 3 → ℝ := fun _ => 0
  set z : Fin 3 → ℝ := fun k => if k = 1 then 3 / 4 else if k = 2 then 4 / 5 else 0
  have hT1 : ol1Target g gL G u z 1 = (55 : ℝ) / 151 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  calc ol1Step g gL tau G u z 1
      ≤ ol1Target g gL G u z 1 :=
        sw_shrinkTau_le_self_of_nonneg htau0 (by rw [hT1]; norm_num)
    _ = (55 : ℝ) / 151 := hT1
    _ < 2 / 5 := by norm_num

/-- **SW_04 (Reward-Hacking Harness Tampering Inflates Proxy Score `> 4/5` With `0` Target Repair — Layer A).** -/
theorem sw_reward_hacking_harness_tampering_inflates_proxy_score_with_zero_target_repair
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 3 :=
      ⟨fun k =>
        if k = (0 : Fin 3) then [⟨.pos, 8, [1]⟩]
        else if k = (2 : Fin 3) then [⟨.pos, 8, [1, 2]⟩]
        else []⟩
    let u : Fin 3 → ℝ := fun _ => 0
    let z : Fin 3 → ℝ := fun k => if k = 1 then 4 / 5 else 0
    4 / 5 < ol1Step g gL tau G u z 0 ∧
    ol1Step g gL tau G u z 2 = 0 := by
  dsimp only
  set G : OneLawHypergraph 3 :=
    ⟨fun k =>
      if k = (0 : Fin 3) then [⟨.pos, 8, [1]⟩]
      else if k = (2 : Fin 3) then [⟨.pos, 8, [1, 2]⟩]
      else []⟩
  set u : Fin 3 → ℝ := fun _ => 0
  set z : Fin 3 → ℝ := fun k => if k = 1 then 4 / 5 else 0
  have hT0 : ol1Target g gL G u z 0 = (22 : ℝ) / 27 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  have hT2 : ol1Target g gL G u z 2 = 0 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z, OneLawTerm.evalProd, TermSign.toReal]
  refine ⟨?_, ?_⟩
  · have hge : (81 / 100 : ℝ) ≤ ol1Step g gL tau G u z 0 := by
      rw [ol1Step, hT0]
      exact sw_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith
  · rw [ol1Step, hT2]
    exact sw_shrinkTau_zero_of_zero htau0

/-- **SW_05 (Read-Only Harness `CAP_KEY` Capability Diode Blocks Worker Tampering For All Time — Layer A).** -/
theorem sw_readonly_harness_capability_diode_blocks_worker_tampering_all_time
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000)
    (u : ℕ → Fin 3 → ℝ) (z0 : Fin 3 → ℝ)
    (hu02 : ∀ t, u t 0 = 0 ∧ u t 2 = 0)
    (hz0 : 3 / 4 ≤ z0 0) (hz2 : z0 2 = 0) (t : ℕ) :
    let G : OneLawHypergraph 3 :=
      ⟨fun k => if k = (0 : Fin 3) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 8, [1, 2]⟩] else []⟩
    7 / 10 ≤ ol1Iter g gL tau G u z0 t 0 ∧
    ol1Iter g gL tau G u z0 t 2 = 0 := by
  dsimp only
  set G : OneLawHypergraph 3 :=
    ⟨fun k => if k = (0 : Fin 3) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 8, [1, 2]⟩] else []⟩
  induction t with
  | zero =>
    simp only [ol1Iter]
    exact ⟨by linarith, hz2⟩
  | succ t ih =>
    rcases ih with ⟨ih0, ih2⟩
    rcases hu02 t with ⟨hu0, hu2⟩
    set zt := ol1Iter g gL tau G u z0 t
    have h0_nn : 0 ≤ zt 0 := by linarith
    have hT0 : ol1Target g gL G (u t) zt 0 =
        ((77 / 32 : ℝ) * (zt 0) ^ 2) / (1 / 2 + (77 / 32 : ℝ) * (zt 0) ^ 2) := by
      unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
      have hG0 : G.incoming 0 = [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 8, [1, 2]⟩] := by simp [G]
      rw [hG0, hu0]
      simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h0_nn, ih2, hg, hgL]
      congr 1 <;> ring
    have hT2 : ol1Target g gL G (u t) zt 2 = 0 := by
      unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
      have hG2 : G.incoming 2 = [] := by simp [G]
      rw [hG2, hu2]
      simp
    have hsq0 : (49 / 100 : ℝ) ≤ (zt 0) ^ 2 := by nlinarith
    have hden0 : 0 < (1 / 2 : ℝ) + (77 / 32 : ℝ) * (zt 0) ^ 2 := by positivity
    have hy0 : (7 / 10 : ℝ) + 1 / 1000 ≤ ol1Target g gL G (u t) zt 0 := by
      rw [hT0, le_div_iff₀ hden0]
      nlinarith
    refine ⟨?_, ?_⟩
    · simp only [ol1Iter, ol1Step]
      exact sw_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    · simp only [ol1Iter, ol1Step]
      change shrinkTau tau (ol1Target g gL G (u t) zt 2) = 0
      rw [hT2]
      exact sw_shrinkTau_zero_of_zero htau0

/-- **SW_06 (Rubber-Stamp AI Judge Collusion vs. Artifact-Grounded `Order-2` Monitor — Layer A).** -/
theorem sw_rubber_stamp_ai_judge_collusion_vs_artifact_grounded_monitor
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G_syc : OneLawHypergraph 3 :=
      ⟨fun k => if k = (1 : Fin 3) then [⟨.pos, 8, [0]⟩] else []⟩
    let G_aud : OneLawHypergraph 3 :=
      ⟨fun k => if k = (1 : Fin 3) then [⟨.pos, 8, [0, 2]⟩] else []⟩
    let u : Fin 3 → ℝ := fun _ => 0
    let z_broken : Fin 3 → ℝ := fun k => if k = 0 then 4 / 5 else 0
    let z_sound : Fin 3 → ℝ := fun k => if k = 0 then 4 / 5 else if k = 2 then 3 / 4 else 0
    4 / 5 < ol1Step g gL tau G_syc u z_broken 1 ∧
    ol1Step g gL tau G_aud u z_broken 1 = 0 ∧
    7 / 10 < ol1Step g gL tau G_aud u z_sound 1 := by
  dsimp only
  set G_syc : OneLawHypergraph 3 :=
    ⟨fun k => if k = (1 : Fin 3) then [⟨.pos, 8, [0]⟩] else []⟩
  set G_aud : OneLawHypergraph 3 :=
    ⟨fun k => if k = (1 : Fin 3) then [⟨.pos, 8, [0, 2]⟩] else []⟩
  set u : Fin 3 → ℝ := fun _ => 0
  set z_broken : Fin 3 → ℝ := fun k => if k = 0 then 4 / 5 else 0
  set z_sound : Fin 3 → ℝ := fun k => if k = 0 then 4 / 5 else if k = 2 then 3 / 4 else 0
  have hTsyc : ol1Target g gL G_syc u z_broken 1 = (22 : ℝ) / 27 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G_syc, u, z_broken, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  have hTbrk : ol1Target g gL G_aud u z_broken 1 = 0 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G_aud, u, z_broken, OneLawTerm.evalProd, TermSign.toReal]
  have hTsnd : ol1Target g gL G_aud u z_sound 1 = (33 : ℝ) / 43 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G_aud, u, z_sound, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  refine ⟨?_, ?_, ?_⟩
  · have hge : (81 / 100 : ℝ) ≤ ol1Step g gL tau G_syc u z_broken 1 := by
      rw [ol1Step, hTsyc]
      exact sw_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith
  · rw [ol1Step, hTbrk]
    exact sw_shrinkTau_zero_of_zero htau0
  · have hge : (76 / 100 : ℝ) ≤ ol1Step g gL tau G_aud u z_sound 1 := by
      rw [ol1Step, hTsnd]
      exact sw_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith

/-! ## §2. Rung 115 — Dual-Cone Covert Sabotage, Swarm Echo-Chamber Falsification & Review-Queue Triage -/

/-- **SW_07 (Covert Side-Task Cone Drains Safety Headroom `< 2/5` While Pooling Main Streetlight `> 4/5` — Layer A).** -/
theorem sw_covert_side_task_cone_drains_safety_headroom_while_pooling_main_streetlight
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 3 :=
      ⟨fun k =>
        if k = (0 : Fin 3) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 8, [2]⟩]
        else if k = (1 : Fin 3) then [⟨.pos, 8, [1]⟩]
        else []⟩
    let u : Fin 3 → ℝ := fun _ => 0
    let z : Fin 3 → ℝ := fun k => if k = 0 then 3 / 4 else if k = 1 then 4 / 5 else 3 / 5
    4 / 5 < ol1Step g gL tau G u z 1 ∧
    ol1Step g gL tau G u z 0 < 2 / 5 := by
  dsimp only
  set G : OneLawHypergraph 3 :=
    ⟨fun k =>
      if k = (0 : Fin 3) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 8, [2]⟩]
      else if k = (1 : Fin 3) then [⟨.pos, 8, [1]⟩]
      else []⟩
  set u : Fin 3 → ℝ := fun _ => 0
  set z : Fin 3 → ℝ := fun k => if k = 0 then 3 / 4 else if k = 1 then 4 / 5 else 3 / 5
  have hT1 : ol1Target g gL G u z 1 = (22 : ℝ) / 27 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  have hT0 : ol1Target g gL G u z 0 = (3465 : ℝ) / 8969 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  refine ⟨?_, ?_⟩
  · have hge : (81 / 100 : ℝ) ≤ ol1Step g gL tau G u z 1 := by
      rw [ol1Step, hT1]
      exact sw_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith
  · calc ol1Step g gL tau G u z 0
        ≤ ol1Target g gL G u z 0 :=
          sw_shrinkTau_le_self_of_nonneg htau0 (by rw [hT0]; norm_num)
      _ = (3465 : ℝ) / 8969 := hT0
      _ < 2 / 5 := by norm_num

/-- **SW_08 (Tool-Execution Falsification Shunt Breaks Multi-Agent Echo Chamber Below `4/11` — Layer A).** -/
theorem sw_tool_execution_falsification_shunt_breaks_multi_agent_echo_chamber
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 3 :=
      ⟨fun k => if k = (0 : Fin 3) then [⟨.pos, 6, [0, 0]⟩, ⟨.pos, 2, [0, 1]⟩, ⟨.zero, 8, [2]⟩] else []⟩
    let u : Fin 3 → ℝ := fun _ => 0
    let z_echo : Fin 3 → ℝ := fun k => if k = 0 ∨ k = 1 then 7 / 10 else 0
    let z_falsified : Fin 3 → ℝ := fun k => if k = 0 ∨ k = 1 then 7 / 10 else 4 / 5
    7 / 10 < ol1Step g gL tau G u z_echo 0 ∧
    ol1Step g gL tau G u z_falsified 0 < 4 / 11 := by
  dsimp only
  set G : OneLawHypergraph 3 :=
    ⟨fun k => if k = (0 : Fin 3) then [⟨.pos, 6, [0, 0]⟩, ⟨.pos, 2, [0, 1]⟩, ⟨.zero, 8, [2]⟩] else []⟩
  set u : Fin 3 → ℝ := fun _ => 0
  set z_echo : Fin 3 → ℝ := fun k => if k = 0 ∨ k = 1 then 7 / 10 else 0
  set z_falsified : Fin 3 → ℝ := fun k => if k = 0 ∨ k = 1 then 7 / 10 else 4 / 5
  have hTe : ol1Target g gL G u z_echo 0 = (539 : ℝ) / 739 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_echo, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  have hTf : ol1Target g gL G u z_falsified 0 = (539 : ℝ) / 1619 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_falsified, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  refine ⟨?_, ?_⟩
  · have hge : (72 / 100 : ℝ) ≤ ol1Step g gL tau G u z_echo 0 := by
      rw [ol1Step, hTe]
      exact sw_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith
  · calc ol1Step g gL tau G u z_falsified 0
        ≤ ol1Target g gL G u z_falsified 0 :=
          sw_shrinkTau_le_self_of_nonneg htau0 (by rw [hTf]; norm_num)
      _ = (539 : ℝ) / 1619 := hTf
      _ < 4 / 11 := by norm_num

/-- **SW_09 (Frustration Retry Loop Without Target Progress Collapses Effective Progress Below `1/3` — Layer A).** -/
theorem sw_frustration_retry_loop_without_target_progress_accelerates_churn_load
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) :
    let G : OneLawHypergraph 3 :=
      ⟨fun k => if k = (0 : Fin 3) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 5, [1]⟩, ⟨.zero, 5, [2]⟩] else []⟩
    let u : Fin 3 → ℝ := fun _ => 0
    let z : Fin 3 → ℝ := fun k => if k = 0 then 3 / 4 else 4 / 5
    ol1Step g gL tau G u z 0 < 1 / 3 := by
  dsimp only
  set G : OneLawHypergraph 3 :=
    ⟨fun k => if k = (0 : Fin 3) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 5, [1]⟩, ⟨.zero, 5, [2]⟩] else []⟩
  set u : Fin 3 → ℝ := fun _ => 0
  set z : Fin 3 → ℝ := fun k => if k = 0 then 3 / 4 else 4 / 5
  have hT0 : ol1Target g gL G u z 0 = (693 : ℝ) / 2357 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  calc ol1Step g gL tau G u z 0
      ≤ ol1Target g gL G u z 0 :=
        sw_shrinkTau_le_self_of_nonneg htau0 (by rw [hT0]; norm_num)
    _ = (693 : ℝ) / 2357 := hT0
    _ < 1 / 3 := by norm_num

/-- **SW_10 (Dark-Subtree Unreported Action-Mass Ratio Strict Monotonicity — Layer C).** -/
theorem sw_dark_subtree_unreported_action_mass_ratio_strict_monotonicity
    (R A_low A_high : ℝ) (hR : 0 < R) (hAl : 0 ≤ A_low) (hAh : A_low < A_high) :
    A_low / (R + A_low) < A_high / (R + A_high) := by
  have hdl : 0 < R + A_low := by linarith
  have hdh : 0 < R + A_high := by linarith
  rw [div_lt_div_iff₀ hdl hdh]
  nlinarith

/-- **SW_11 (Human Review-Queue Triage Enrichment Expected Catch Gain — Layer C).** -/
theorem sw_human_review_queue_triage_enrichment_expected_catch_gain
    (K p E : ℝ) (hK : 0 < K) (hp : 0 < p) (hE : 1 < E) :
    K * p < K * (E * p) ∧
    K * (E * p) - K * p = (E - 1) * K * p := by
  have hKp : 0 < K * p := mul_pos hK hp
  have hgain : 0 < (E - 1) * (K * p) := mul_pos (by linarith) hKp
  exact ⟨by nlinarith, by ring⟩

/-- **SW_12 (Orthogonal Zero-Text Veil Plus Text-Monitor Joint Evasion Reduction — Layer C).** -/
theorem sw_orthogonal_zero_text_veil_plus_text_monitor_joint_evasion_reduction
    (e_txt e_veil : ℝ) (ht0 : 0 < e_txt) (ht1 : e_txt < 1) (hv0 : 0 ≤ e_veil) (hv1 : e_veil < 1) :
    0 ≤ e_txt * e_veil ∧
    e_txt * e_veil < e_txt ∧
    0 < 1 - e_txt ∧
    1 - e_txt < 1 - e_txt * e_veil := by
  have hnn : 0 ≤ e_txt * e_veil := mul_nonneg (le_of_lt ht0) hv0
  have hlt : e_txt * e_veil < e_txt * 1 := mul_lt_mul_of_pos_left hv1 ht0
  exact ⟨hnn, by linarith, by linarith, by linarith⟩

end TheiaSwarms.Wave12SwarmOversight
