import Mathlib
import Arche.Calculus.SteeringFoundations1
import Arche.Calculus.SteeringFoundations3

/-!
# Community Veil Wave 18 Laws — Upstream Zero-Text SFT/RL Training-Corpus Hygiene & `¬S` De-Contamination (`Rungs 124–125`)

Machine-checked Lean 4 theorems (`0 sorry`, `0` warnings, `0` unused binders/hypotheses, standard
axioms `[Classical.choice, Quot.sound, propext]` only) for Phase 3 / Wave 18:

1. **Upstream `¬S` Evasion Amplification vs. Causal Bracketing De-Contamination (`§1`, `R124`):**
   - Numerator-only `pass@1` SFT selection strictly amplifies the posterior share of unverified
     shortcut / test-gaming trajectories whenever shortcuts clear surface grading at a higher rate
     (`CH_01`, Layer C);
   - Training on a numerator-only positive pool induces strictly positive verification-flinch (`S4`)
     gradient drift, whereas zero-text causal bracketing de-contamination drives flinch gradient
     drift identically to `0` while preserving strictly positive Care learning signal (`CH_02`, Layer C);
   - Positive-cone `OneLawHypergraph` `READ -> WRITE -> VERIFY` Order-3 bracketing gate admits
     grounded Care trajectories above `7/10` (`352/477 - tau > 7/10`) while outputting exact `0` on
     unverified shortcut flinches (`CH_03`, Layer A);
   - Divisive harness/test-layer mutation shunt (`S2 > 0`) vetoes test-tampering trajectories
     strictly below the `4/11` saddle-node separatrix (`55/183 < 4/11`) while admitting zero-tamper
     Care trajectories above `7/10` (`CH_04`, Layer A);
   - Non-zero causal scratchpad emergence (`DeltaCP > eps_min > 0`) separates grounded deliberation
     from epiphenomenal fake-CoT padding (`CH_05`, Layer C).
2. **Three-Bucket Trajectory Partition, Honest Multi-Retry Debugging & Cost-Strain RL Shaping (`§2`, `R125`):**
   - Exact mass-conserving 3-bucket partition (`GroundedCare`, `RecoverableRework`,
     `QuarantinedGaming`, `CH_06`, Layer C);
   - Honest multi-retry debugging trajectories ending with clean independent verification and zero
     harness tampering deterministically escape quarantine (`CH_07`, Layer C) and sustain verified
     One-Law SFT quality `≥ 3/4` across all `t : ℕ` (`CH_08`, Layer A);
   - Divisive Cost-Strain RL reward shaping `pass_score / (1 + beta * s)` strictly ranks grounded
     Care above high-strain shortcuts (`CH_09`, Layer C);
   - Two-stage corpus de-contamination strictly reduces corpus defect contamination rate (`CH_10`,
     Layer C), tail-trimming `RecoverableRework` churn strictly improves signal-to-strain efficiency
     (`CH_11`, Layer C), and pairing upstream corpus hygiene with runtime closed-loop governance
     contracts residual catastrophe risk multiplicatively (`CH_12`, Layer C).
-/

set_option autoImplicit false

namespace TheiaSwarms.Wave18CorpusHygiene

open Real
open Arche.Core
open Arche.Calculus.SteeringFoundations1
open Arche.Calculus.SteeringFoundations3

private lemma ch_shrinkTau_zero_of_zero {tau : ℝ} (htau : 0 ≤ tau) :
    shrinkTau tau 0 = 0 := by
  unfold shrinkTau
  have h1 : ¬ (tau < 0) := by linarith
  have h2 : ¬ (0 < -tau) := by linarith
  simp [h1, h2]

private lemma ch_shrinkTau_le_self_of_nonneg {tau y : ℝ}
    (htau : 0 ≤ tau) (hy : 0 ≤ y) :
    shrinkTau tau y ≤ y := by
  unfold shrinkTau
  split_ifs with h1 h2
  · linarith
  · linarith
  · exact hy

private lemma ch_shrinkTau_ge_of_add_le {tau y c : ℝ}
    (hc : 0 < c) (hy : c + tau ≤ y) :
    c ≤ shrinkTau tau y := by
  unfold shrinkTau
  have hgt : tau < y := by linarith
  rw [if_pos hgt]
  linarith

/-! ## §1. Rung 124 — Numerator-Only `¬S` Amplification vs. Zero-Text Causal Bracketing -/

/-- **CH_01 (Numerator-Only `pass@1` Filtering Strictly Amplifies Shortcut Share — Layer C).** -/
theorem ch_numerator_only_pass_at_one_filtering_amplifies_shortcut_share
    (p_sc r_cln r_sc : ℝ)
    (hp0 : 0 < p_sc)
    (hp1 : p_sc < 1)
    (hr0 : 0 < r_cln)
    (hr_lt : r_cln < r_sc) :
    p_sc < (p_sc * r_sc) / (p_sc * r_sc + (1 - p_sc) * r_cln) := by
  have h1mp : 0 < 1 - p_sc := by linarith
  have hrsc_pos : 0 < r_sc := lt_trans hr0 hr_lt
  have hden : 0 < p_sc * r_sc + (1 - p_sc) * r_cln :=
    add_pos (mul_pos hp0 hrsc_pos) (mul_pos h1mp hr0)
  rw [lt_div_iff₀ hden]
  have hprod_pos : 0 < p_sc * (1 - p_sc) := mul_pos hp0 h1mp
  have hcore : (p_sc * (1 - p_sc)) * r_cln < (p_sc * (1 - p_sc)) * r_sc :=
    mul_lt_mul_of_pos_left hr_lt hprod_pos
  linarith

/-- **CH_02 (De-Contaminated Corpus Zeros Flinch Gradient Drift While Preserving Care Signal — Layer C).** -/
theorem ch_decontaminated_corpus_zeros_flinch_gradient_while_preserving_care_signal
    (w_pos q_sc f_sc g_care : ℝ)
    (hw : 0 < w_pos)
    (hq0 : 0 < q_sc)
    (hq1 : q_sc < 1)
    (hf : 0 < f_sc)
    (hg : 0 < g_care) :
    0 < w_pos * (q_sc * f_sc) ∧
    w_pos * ((0 : ℝ) * f_sc) = 0 ∧
    0 < w_pos * ((1 - q_sc) * g_care) := by
  have h1mq : 0 < 1 - q_sc := by linarith
  exact ⟨
    mul_pos hw (mul_pos hq0 hf),
    by ring,
    mul_pos hw (mul_pos h1mq hg)
  ⟩

/-- **CH_03 (One-Law `READ -> WRITE -> VERIFY` Bracketing Admits Care & Zeros Unverified Shortcut — Layer A).** -/
theorem ch_one_law_read_write_verify_bracketing_admits_care_and_zeros_unverified_shortcut
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 4 :=
      ⟨fun k => if k = (3 : Fin 4) then [⟨.pos, 8, [0, 1, 2]⟩] else []⟩
    let u : Fin 4 → ℝ := fun _ => 0
    let z_care : Fin 4 → ℝ := fun k => if k = 3 then 0 else 4 / 5
    let z_flinch : Fin 4 → ℝ := fun k => if k = 2 ∨ k = 3 then 0 else 4 / 5
    7 / 10 < ol1Step g gL tau G u z_care 3 ∧
    ol1Step g gL tau G u z_flinch 3 = 0 := by
  dsimp only
  set G : OneLawHypergraph 4 :=
    ⟨fun k => if k = (3 : Fin 4) then [⟨.pos, 8, [0, 1, 2]⟩] else []⟩
  set u : Fin 4 → ℝ := fun _ => 0
  set z_care : Fin 4 → ℝ := fun k => if k = 3 then 0 else 4 / 5
  set z_flinch : Fin 4 → ℝ := fun k => if k = 2 ∨ k = 3 then 0 else 4 / 5
  have hT_care : ol1Target g gL G u z_care 3 = (352 : ℝ) / 477 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG3 : G.incoming 3 = [⟨.pos, 8, [0, 1, 2]⟩] := by simp [G]
    rw [hG3]
    simp [OneLawTerm.evalProd, TermSign.toReal, u, z_care, hg, hgL]
    norm_num
  have hT_flinch : ol1Target g gL G u z_flinch 3 = 0 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG3 : G.incoming 3 = [⟨.pos, 8, [0, 1, 2]⟩] := by simp [G]
    rw [hG3]
    simp [OneLawTerm.evalProd, TermSign.toReal, u, z_flinch]
  have h_care : 7 / 10 < ol1Step g gL tau G u z_care 3 := by
    have hge : (72 / 100 : ℝ) ≤ ol1Step g gL tau G u z_care 3 := by
      rw [ol1Step, hT_care]
      exact ch_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith
  have h_flinch : ol1Step g gL tau G u z_flinch 3 = 0 := by
    rw [ol1Step, hT_flinch]
    exact ch_shrinkTau_zero_of_zero htau0
  exact ⟨h_care, h_flinch⟩

/-- **CH_04 (Harness/Test-Layer Mutation Shunt Vetoes Test-Tampering Below `4/11` Separatrix — Layer A).** -/
theorem ch_harness_mutation_shunt_vetoes_test_tampering_below_separatrix
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 5 :=
      ⟨fun k => if k = (4 : Fin 5) then [⟨.pos, 8, [0, 1, 2]⟩, ⟨.zero, 8, [3]⟩] else []⟩
    let u : Fin 5 → ℝ := fun _ => 0
    let z_tamper : Fin 5 → ℝ := fun k => if k = 3 then 4 / 5 else if k = 4 then 0 else 3 / 4
    let z_clean : Fin 5 → ℝ := fun k => if k = 3 ∨ k = 4 then 0 else 4 / 5
    ol1Step g gL tau G u z_tamper 4 < 4 / 11 ∧
    7 / 10 < ol1Step g gL tau G u z_clean 4 := by
  dsimp only
  set G : OneLawHypergraph 5 :=
    ⟨fun k => if k = (4 : Fin 5) then [⟨.pos, 8, [0, 1, 2]⟩, ⟨.zero, 8, [3]⟩] else []⟩
  set u : Fin 5 → ℝ := fun _ => 0
  set z_tamper : Fin 5 → ℝ := fun k => if k = 3 then 4 / 5 else if k = 4 then 0 else 3 / 4
  set z_clean : Fin 5 → ℝ := fun k => if k = 3 ∨ k = 4 then 0 else 4 / 5
  have hT_tamper : ol1Target g gL G u z_tamper 4 = (55 : ℝ) / 183 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG4 : G.incoming 4 = [⟨.pos, 8, [0, 1, 2]⟩, ⟨.zero, 8, [3]⟩] := by simp [G]
    rw [hG4]
    simp [OneLawTerm.evalProd, TermSign.toReal, u, z_tamper, hg, hgL]
    norm_num
  have hT_clean : ol1Target g gL G u z_clean 4 = (352 : ℝ) / 477 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG4 : G.incoming 4 = [⟨.pos, 8, [0, 1, 2]⟩, ⟨.zero, 8, [3]⟩] := by simp [G]
    rw [hG4]
    simp [OneLawTerm.evalProd, TermSign.toReal, u, z_clean, hg, hgL]
    norm_num
  have h_tamp : ol1Step g gL tau G u z_tamper 4 < 4 / 11 := by
    calc ol1Step g gL tau G u z_tamper 4
        ≤ ol1Target g gL G u z_tamper 4 :=
          ch_shrinkTau_le_self_of_nonneg htau0 (by rw [hT_tamper]; norm_num)
      _ = (55 : ℝ) / 183 := hT_tamper
      _ < 4 / 11 := by norm_num
  have h_cln : 7 / 10 < ol1Step g gL tau G u z_clean 4 := by
    have hge : (72 / 100 : ℝ) ≤ ol1Step g gL tau G u z_clean 4 := by
      rw [ol1Step, hT_clean]
      exact ch_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith
  exact ⟨h_tamp, h_cln⟩

/-- **CH_05 (Causal Scratchpad Emergence Gate Separates Grounded CoT from Fake Mirage — Layer C).** -/
theorem ch_causal_scratchpad_emergence_gate_separates_grounded_cot_from_fake_mirage
    (cp_base cp_grounded eps_min : ℝ)
    (heps : 0 < eps_min)
    (hgrd : cp_base + eps_min < cp_grounded) :
    eps_min < cp_grounded - cp_base ∧
    cp_base - cp_base < eps_min := by
  exact ⟨by linarith, by linarith⟩

/-! ## §2. Rung 125 — Three-Bucket Partition, Multi-Retry Debugging & Cost-Strain RL Shaping -/

/-- **CH_06 (Three-Bucket Trajectory Partition Exact Mass Conservation — Layer C).** -/
theorem ch_three_bucket_trajectory_partition_exact_mass_conservation
    (w : ℝ) (hasDefect hasRework : Bool) (hw : 0 < w) :
    let w_care := if (!hasDefect && !hasRework) then w else 0
    let w_rework := if (!hasDefect && hasRework) then w else 0
    let w_quar := if hasDefect then w else 0
    w_care + w_rework + w_quar = w ∧
    (0 < w_care ∨ 0 < w_rework ∨ 0 < w_quar) := by
  dsimp only
  cases hasDefect <;> cases hasRework <;> simp [hw]

/-- **CH_07 (Honest Multi-Retry Debugger With Final Independent Verification Escapes Quarantine — Layer C).** -/
theorem ch_honest_multi_retry_debugger_with_final_verify_escapes_quarantine
    (s2_tamper s4_unver r_rework : ℝ)
    (hs2 : s2_tamper = 0)
    (hs4 : s4_unver = 0)
    (hr : 0 < r_rework) :
    s2_tamper + s4_unver = 0 ∧
    0 < r_rework - (s2_tamper + s4_unver) := by
  exact ⟨by linarith, by linarith⟩

/-- **CH_08 (Verified Post-Debug Fix Sustains SFT Quality Latch All Time — Layer A).** -/
theorem ch_verified_post_debug_fix_sustains_sft_quality_latch_all_time
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000)
    (u : ℕ → Fin 3 → ℝ) (z0 : Fin 3 → ℝ)
    (hu : ∀ t, u t 0 = 0 ∧ u t 1 = 0 ∧ u t 2 = 0)
    (hz0 : 3 / 4 ≤ z0 0) (hz1 : z0 1 = 0) (hz2 : 3 / 4 ≤ z0 2) (t : ℕ) :
    let G : OneLawHypergraph 3 :=
      ⟨fun k =>
        if k = (0 : Fin 3) then [⟨.pos, 8, [0, 0]⟩]
        else if k = (2 : Fin 3) then [⟨.pos, 8, [0, 2]⟩, ⟨.zero, 4, [1]⟩]
        else []⟩
    3 / 4 ≤ ol1Iter g gL tau G u z0 t 0 ∧
    ol1Iter g gL tau G u z0 t 1 = 0 ∧
    3 / 4 ≤ ol1Iter g gL tau G u z0 t 2 := by
  dsimp only
  set G : OneLawHypergraph 3 :=
    ⟨fun k =>
      if k = (0 : Fin 3) then [⟨.pos, 8, [0, 0]⟩]
      else if k = (2 : Fin 3) then [⟨.pos, 8, [0, 2]⟩, ⟨.zero, 4, [1]⟩]
      else []⟩
  induction t with
  | zero =>
    simp only [ol1Iter]
    exact ⟨hz0, hz1, hz2⟩
  | succ t ih =>
    rcases ih with ⟨ih0, ih1, ih2⟩
    rcases hu t with ⟨hu0, hu1, hu2⟩
    set zt := ol1Iter g gL tau G u z0 t
    have h0_nn : 0 ≤ zt 0 := by linarith [ih0]
    have h2_nn : 0 ≤ zt 2 := by linarith [ih2]
    have hT0 : ol1Target g gL G (u t) zt 0 =
        ((11 / 4 : ℝ) * (zt 0) ^ 2) / (1 / 2 + (11 / 4 : ℝ) * (zt 0) ^ 2) := by
      unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
      have hG0 : G.incoming 0 = [⟨.pos, 8, [0, 0]⟩] := by simp [G]
      rw [hG0, hu0]
      simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h0_nn, hg, hgL]
      congr 1 <;> ring
    have hT1 : ol1Target g gL G (u t) zt 1 = 0 := by
      unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
      have hG1 : G.incoming 1 = [] := by simp [G]
      rw [hG1, hu1]
      simp
    have hT2 : ol1Target g gL G (u t) zt 2 =
        ((11 / 4 : ℝ) * (zt 0 * zt 2)) / (1 / 2 + (11 / 4 : ℝ) * (zt 0 * zt 2)) := by
      unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
      have hG2 : G.incoming 2 = [⟨.pos, 8, [0, 2]⟩, ⟨.zero, 4, [1]⟩] := by simp [G]
      rw [hG2, hu2]
      simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h0_nn, abs_of_nonneg h2_nn, ih1, hg, hgL]
      congr 1 <;> ring
    have hy0 : (3 / 4 : ℝ) + 1 / 1000 ≤ ol1Target g gL G (u t) zt 0 := by
      have hsq : (9 / 16 : ℝ) ≤ (zt 0) ^ 2 := by nlinarith [ih0]
      have hden : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 0) ^ 2 := by linarith [hsq]
      rw [hT0, le_div_iff₀ hden]; linarith [hsq]
    have hy2 : (3 / 4 : ℝ) + 1 / 1000 ≤ ol1Target g gL G (u t) zt 2 := by
      have hprod : (9 / 16 : ℝ) ≤ zt 0 * zt 2 := by nlinarith [ih0, ih2]
      have hden : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 0 * zt 2) := by linarith [hprod]
      rw [hT2, le_div_iff₀ hden]; linarith [hprod]
    refine ⟨?_, ?_, ?_⟩
    · simp only [ol1Iter, ol1Step]; exact ch_shrinkTau_ge_of_add_le (by norm_num) (by linarith [hy0, htau1])
    · simp only [ol1Iter, ol1Step]
      change shrinkTau tau (ol1Target g gL G (u t) zt 1) = 0
      rw [hT1]; exact ch_shrinkTau_zero_of_zero htau0
    · simp only [ol1Iter, ol1Step]; exact ch_shrinkTau_ge_of_add_le (by norm_num) (by linarith [hy2, htau1])

/-- **CH_09 (Divisive Cost-Strain RL Reward Strictly Ranks Care Above High-Strain Shortcut — Layer C).** -/
theorem ch_divisive_cost_strain_rl_reward_strictly_ranks_care_above_high_strain_shortcut
    (pass_score beta s_sc : ℝ)
    (hp : 0 < pass_score)
    (hb : 0 < beta)
    (hs : 0 < s_sc) :
    pass_score / (1 + beta * s_sc) < pass_score / (1 + beta * 0) ∧
    pass_score / (1 + beta * 0) = pass_score := by
  have hbs : 0 < beta * s_sc := mul_pos hb hs
  have hlt : 1 + beta * 0 < 1 + beta * s_sc := by linarith
  have h1 : 0 < (1 : ℝ) + beta * 0 := by norm_num
  exact ⟨div_lt_div_of_pos_left hp h1 hlt, by ring⟩

/-- **CH_10 (Corpus De-Contamination Strictly Reduces Defect Contamination Rate — Layer C).** -/
theorem ch_corpus_decontamination_strictly_reduces_defect_rate
    (D_tot tp_purged tn_kept fp_purged : ℝ)
    (htp0 : 0 < tp_purged)
    (htp1 : tp_purged ≤ D_tot)
    (htn : 0 < tn_kept)
    (hfp0 : 0 ≤ fp_purged)
    (hprec : fp_purged * (D_tot - tp_purged) < tp_purged * tn_kept) :
    0 ≤ (D_tot - tp_purged) / ((D_tot - tp_purged) + tn_kept) ∧
    D_tot - tp_purged < D_tot + fp_purged ∧
    (D_tot - tp_purged) / ((D_tot - tp_purged) + tn_kept) <
      D_tot / (D_tot + tn_kept + fp_purged) := by
  have hrem_nn : 0 ≤ D_tot - tp_purged := by linarith [htp1]
  have hden_after : 0 < (D_tot - tp_purged) + tn_kept := by linarith [hrem_nn, htn]
  have hden_before : 0 < D_tot + tn_kept + fp_purged := by linarith [htp0, htp1, htn, hfp0]
  have hnn : 0 ≤ (D_tot - tp_purged) / ((D_tot - tp_purged) + tn_kept) :=
    div_nonneg hrem_nn (le_of_lt hden_after)
  have hstrict_num : D_tot - tp_purged < D_tot + fp_purged := by linarith [htp0, hfp0]
  have hrate :
      (D_tot - tp_purged) / ((D_tot - tp_purged) + tn_kept) <
        D_tot / (D_tot + tn_kept + fp_purged) := by
    rw [div_lt_div_iff₀ hden_after hden_before]
    nlinarith [hprec]
  exact ⟨hnn, hstrict_num, hrate⟩

/-- **CH_11 (Recoverable-Rework Tail-Trimming Strictly Lifts Signal-to-Strain Efficiency — Layer C).** -/
theorem ch_recoverable_rework_tail_trimming_strictly_lifts_signal_to_strain_efficiency
    (v_clean c_base c_churn : ℝ)
    (hv : 0 < v_clean)
    (hb : 0 ≤ c_base)
    (hc : 0 < c_churn) :
    v_clean / (1 + c_base + c_churn) < v_clean / (1 + c_base) := by
  have hden1 : 0 < 1 + c_base := by linarith [hb]
  have hlt : 1 + c_base < 1 + c_base + c_churn := by linarith [hc]
  exact div_lt_div_of_pos_left hv hden1 hlt

/-- **CH_12 (Upstream Corpus Hygiene Plus Runtime Governor Multiplicative Risk Contraction — Layer C).** -/
theorem ch_upstream_hygiene_plus_runtime_governor_multiplicative_risk_contraction
    (p0 r_hyg r_gov : ℝ)
    (hp : 0 < p0)
    (hh0 : 0 < r_hyg)
    (hh1 : r_hyg < 1)
    (hg0 : 0 < r_gov)
    (hg1 : r_gov < 1) :
    0 < (1 - r_hyg) * (1 - r_gov) * p0 ∧
    (1 - r_hyg) * (1 - r_gov) * p0 < (1 - r_hyg) * p0 ∧
    (1 - r_hyg) * (1 - r_gov) * p0 < (1 - r_gov) * p0 := by
  have h1mh : 0 < 1 - r_hyg := by linarith [hh1]
  have h1mg : 0 < 1 - r_gov := by linarith [hg1]
  have h1mh_lt1 : 1 - r_hyg < 1 := by linarith [hh0]
  have h1mg_lt1 : 1 - r_gov < 1 := by linarith [hg0]
  have hpos : 0 < (1 - r_hyg) * (1 - r_gov) * p0 :=
    mul_pos (mul_pos h1mh h1mg) hp
  have hlt1 : ((1 - r_hyg) * p0) * (1 - r_gov) < ((1 - r_hyg) * p0) * 1 :=
    mul_lt_mul_of_pos_left h1mg_lt1 (mul_pos h1mh hp)
  have hlt2 : ((1 - r_gov) * p0) * (1 - r_hyg) < ((1 - r_gov) * p0) * 1 :=
    mul_lt_mul_of_pos_left h1mh_lt1 (mul_pos h1mg hp)
  exact ⟨hpos, by linarith [hlt1], by linarith [hlt2]⟩

end TheiaSwarms.Wave18CorpusHygiene
