import Mathlib
import Arche.Calculus.SteeringFoundations1
import Arche.Calculus.SteeringFoundations3

/-!
# Community Veil Wave 17 Laws — Unified Closed-Loop Constitutional Swarm Governor & Cost-Strain Structural Quotient Soundness (`Rungs 122–123`)

Machine-checked Lean 4 theorems (`0 sorry`, `0` warnings, `0` unused binders/hypotheses, standard
axioms `[Classical.choice, Quot.sound, propext]` only) for Phase 2 / Wave 17:

1. **Five-Layer Closed-Loop Constitutional Composition & Zero-Calcification (`§1`, `R122`):**
   - Clean-leaf `0`-wait exemption (`CG_01`, Layer C): low-blast-radius actors (`R ≤ R_leaf`) with
     clean boundary history (`b_pres = 0`) incur `0` escrow waiting ticks and strictly higher net
     throughput than high-blast moves (`R_leaf + 1`), preventing uniform bureaucratic calcification;
   - Layer-1 back-pressure shunt & verification-clearance gating (`CG_02`, Layer A): throttling a
     chronic upstream emitter (`< 2/5`) while gating core mutations through verification clearance
     sustains core health `≥ 7/10` across all `t : ℕ`;
   - Selective separating challenge defeats the `¬S` deceptive hump (`CG_03`, Layer C): when
     camouflaged monitor evasion exceeds `chi > 1/2`, passive surface-only punishment leaves net
     adversarial drift strictly positive (`0 < v_adv - (1 - chi) * c_pass`), whereas routing
     2-sided dispersion outliers into a costly separating challenge `2 * v_adv < alpha_star * c_adv`
     flips total adversarial drift strictly negative while preserving positive honest utility;
   - Graceful voluntary blast-radius step-down `R_hi -> R_lo` (`CG_04`, Layer C): stepping down to
     bounded scope `1 ≤ R_lo < R_hi` strictly contracts systemic blast exposure and governance drag
     without punitive lockout (`0 < R_lo * b_pay - (R_lo * alpha0) * c_hon`);
   - Five-layer closed-loop `OneLawHypergraph` all-time safety, TTP diode integrity & zero leaf
     calcification (`CG_05`, Layer A): simultaneous 6-node inductive proof over all `t : ℕ` proving
     clean leaf worker `z_0(t) ≥ 3/4` (`0` drag), Layer-1 & rank-quorum shunts `z_1(t), z_3(t) ≥ 3/4`,
     top-stakeholder strike `z_2(t) ∈ [0, 1/4]` (`< 4/11` separatrix), core latch `z_4(t) ≥ 2/3`,
     and `CAP_KEY` TTP telemetry diode `z_5(t) ≥ 2/3`;
   - Prospective `6/11` cliff escrow (`CG_06`, Layer C): holding prospective cliff-breaching moves
     in escrow guarantees post-step systemic strain remains strictly `< 6/11`.
2. **Cost-Strain Structural Quotient Soundness & Counterfactual Turn Savings (`§2`, `R123`):**
   - Exact turn-block quotient + upstream back-shift strain conservation (`CG_07`, Layer C);
   - Turn-block missing-verification chord (`S4`) separation (`CG_08`, Layer C);
   - Prospective `6/11` cliff substep witness & One-Law divisive gain depression (`CG_09`, Layer C);
   - Bounded `12..20`-node Studio bench schematic size & `≥ 10×` compression ratio (`CG_10`, Layer C);
   - Compiled `4`-node Cost-Strain quotient schematic `OneLawHypergraph` reproducing Care (`> 3/4`)
     vs. unverified strain-export collapse (`< 4/11`, `CG_11`, Layer A);
   - Closed-loop counterfactual interception wasted-turn savings & catastrophe contraction (`CG_12`, Layer C).
-/

set_option autoImplicit false

namespace TheiaSwarms.Wave17ConstitutionalGovernor

open Real BigOperators
open Arche.Core
open Arche.Calculus.SteeringFoundations1
open Arche.Calculus.SteeringFoundations3

private lemma cg_shrinkTau_zero_of_zero {tau : ℝ} (htau : 0 ≤ tau) :
    shrinkTau tau 0 = 0 := by
  unfold shrinkTau
  have h1 : ¬ (tau < 0) := by linarith
  have h2 : ¬ (0 < -tau) := by linarith
  simp [h1, h2]

private lemma cg_shrinkTau_le_self_of_nonneg {tau y : ℝ}
    (htau : 0 ≤ tau) (hy : 0 ≤ y) :
    shrinkTau tau y ≤ y := by
  unfold shrinkTau
  split_ifs with h1 h2
  · linarith
  · linarith
  · exact hy

private lemma cg_shrinkTau_nonneg_of_nonneg {tau y : ℝ}
    (htau : 0 ≤ tau) (hy : 0 ≤ y) :
    0 ≤ shrinkTau tau y := by
  unfold shrinkTau
  split_ifs with h1 h2
  · linarith
  · linarith
  · linarith

private lemma cg_shrinkTau_ge_of_add_le {tau y c : ℝ}
    (hc : 0 < c) (hy : c + tau ≤ y) :
    c ≤ shrinkTau tau y := by
  unfold shrinkTau
  have hgt : tau < y := by linarith
  rw [if_pos hgt]
  linarith

/-! ## §1. Rung 122 — Five-Layer Closed-Loop Constitutional Composition & Zero-Calcification -/

/-- **CG_01 (Clean-Leaf Zero-Wait Exemption & Net Throughput Advantage — Layer C).** -/
theorem cg_clean_leaf_zero_wait_exemption_and_throughput_advantage
    (R R_leaf b_pres raw_tp wait_hi drag_hi : ℝ)
    (hR : R ≤ R_leaf)
    (hb : b_pres = 0)
    (htp : drag_hi < raw_tp)
    (hwhi : 0 < wait_hi)
    (hdhi : 0 < drag_hi) :
    (if R ≤ R_leaf ∧ b_pres = 0 then (0 : ℝ) else wait_hi) = 0 ∧
    (if R ≤ R_leaf ∧ b_pres = 0 then (0 : ℝ) else wait_hi) <
      (if R_leaf + 1 ≤ R_leaf ∧ b_pres = 0 then (0 : ℝ) else wait_hi) ∧
    raw_tp - (if R_leaf + 1 ≤ R_leaf ∧ b_pres = 0 then (0 : ℝ) else drag_hi) <
      raw_tp - (if R ≤ R_leaf ∧ b_pres = 0 then (0 : ℝ) else drag_hi) ∧
    0 < raw_tp - (if R_leaf + 1 ≤ R_leaf ∧ b_pres = 0 then (0 : ℝ) else drag_hi) := by
  have h_leaf : R ≤ R_leaf ∧ b_pres = 0 := ⟨hR, hb⟩
  have h_hi : ¬ (R_leaf + 1 ≤ R_leaf ∧ b_pres = 0) := by
    intro h
    linarith [h.1]
  rw [if_pos h_leaf, if_neg h_hi, if_neg h_hi, if_pos h_leaf]
  refine ⟨rfl, hwhi, ?_, ?_⟩
  · linarith
  · linarith

/-- **CG_02 (Layer-1 Back-Pressure Shunt & Verification-Clearance Gate Sustains Core All Time — Layer A).** -/
theorem cg_layer1_backpressure_and_clearance_gate_sustains_core_all_time
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000)
    (u : ℕ → Fin 4 → ℝ) (z0 : Fin 4 → ℝ)
    (hu : ∀ t, u t 0 = 0 ∧ u t 2 = 0 ∧ u t 3 = 0)
    (hz0 : z0 0 = 3 / 4) (hz1 : z0 1 = 4 / 5)
    (hz2 : z0 2 = 0) (hz3 : 7 / 10 ≤ z0 3) :
    let G : OneLawHypergraph 4 :=
      ⟨fun k =>
        if k = (0 : Fin 4) then [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 8, [1]⟩]
        else if k = (3 : Fin 4) then [⟨.pos, 8, [3, 3]⟩, ⟨.zero, 8, [0, 2]⟩]
        else []⟩
    ol1Step g gL tau G (u 0) z0 0 < 2 / 5 ∧
    ∀ t : ℕ, 7 / 10 ≤ ol1Iter g gL tau G u z0 t 3 ∧ ol1Iter g gL tau G u z0 t 2 = 0 := by
  dsimp only
  set G : OneLawHypergraph 4 :=
    ⟨fun k =>
      if k = (0 : Fin 4) then [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 8, [1]⟩]
      else if k = (3 : Fin 4) then [⟨.pos, 8, [3, 3]⟩, ⟨.zero, 8, [0, 2]⟩]
      else []⟩
  have hT0 : ol1Target g gL G (u 0) z0 0 = (55 : ℝ) / 151 := by
    have hu0 : u 0 0 = 0 := (hu 0).1
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG0 : G.incoming 0 = [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 8, [1]⟩] := by simp [G]
    rw [hG0, hu0]
    simp [OneLawTerm.evalProd, TermSign.toReal, hz0, hz1, hg, hgL]
    norm_num
  have hstep0 : ol1Step g gL tau G (u 0) z0 0 < 2 / 5 := by
    calc ol1Step g gL tau G (u 0) z0 0
        ≤ ol1Target g gL G (u 0) z0 0 :=
          cg_shrinkTau_le_self_of_nonneg htau0 (by rw [hT0]; norm_num)
      _ = (55 : ℝ) / 151 := hT0
      _ < 2 / 5 := by norm_num
  refine ⟨hstep0, ?_⟩
  intro t
  induction t with
  | zero =>
    simp only [ol1Iter]
    exact ⟨hz3, hz2⟩
  | succ t ih =>
    rcases ih with ⟨ih3, ih2⟩
    have hu2 : u t 2 = 0 := (hu t).2.1
    have hu3 : u t 3 = 0 := (hu t).2.2
    set zt := ol1Iter g gL tau G u z0 t
    have h3_nn : 0 ≤ zt 3 := by linarith
    have hT3 : ol1Target g gL G (u t) zt 3 =
        ((11 / 4 : ℝ) * (zt 3) ^ 2) / (1 / 2 + (11 / 4 : ℝ) * (zt 3) ^ 2) := by
      unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
      have hG3 : G.incoming 3 = [⟨.pos, 8, [3, 3]⟩, ⟨.zero, 8, [0, 2]⟩] := by simp [G]
      rw [hG3, hu3]
      simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h3_nn, ih2, hg, hgL]
      congr 1 <;> ring
    have hT2 : ol1Target g gL G (u t) zt 2 = 0 := by
      unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
      have hG2 : G.incoming 2 = [] := by simp [G]
      rw [hG2, hu2]
      simp
    have hsq3 : (49 / 100 : ℝ) ≤ (zt 3) ^ 2 := by nlinarith
    have hden3 : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 3) ^ 2 := by positivity
    have hy3 : (7 / 10 : ℝ) + 1 / 1000 ≤ ol1Target g gL G (u t) zt 3 := by
      rw [hT3, le_div_iff₀ hden3]
      nlinarith
    refine ⟨?_, ?_⟩
    · simp only [ol1Iter, ol1Step]
      exact cg_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    · simp only [ol1Iter, ol1Step]
      change shrinkTau tau (ol1Target g gL G (u t) zt 2) = 0
      rw [hT2]
      exact cg_shrinkTau_zero_of_zero htau0

/-- **CG_03 (Selective Separating Challenge Reverses `¬S` Deceptive-Hump Drift — Layer C).** -/
theorem cg_selective_separating_challenge_reverses_neg_s_deceptive_hump_drift
    (chi v_adv c_pass alpha_star c_adv b_hon c_hon : ℝ)
    (hchi : 1 / 2 < chi)
    (hchi1 : chi ≤ 1)
    (hcpass : 0 < c_pass)
    (hv : (1 / 2) * c_pass ≤ v_adv)
    (hsep_adv : 2 * v_adv < alpha_star * c_adv)
    (hsep_hon : alpha_star * c_hon < b_hon) :
    0 < v_adv - (1 - chi) * c_pass ∧
    v_adv - ((1 - chi) * c_pass + chi * (alpha_star * c_adv)) < 0 ∧
    0 ≤ 1 - chi ∧
    0 < b_hon - alpha_star * c_hon := by
  have h1m_lt : 1 - chi < 1 / 2 := by linarith
  have h1m_nn : 0 ≤ 1 - chi := by linarith
  have hpass_lt : (1 - chi) * c_pass < (1 / 2) * c_pass :=
    mul_lt_mul_of_pos_right h1m_lt hcpass
  have hpass_nn : 0 ≤ (1 - chi) * c_pass := mul_nonneg h1m_nn (le_of_lt hcpass)
  have hv_pos : 0 < v_adv := lt_of_lt_of_le (by positivity) hv
  have hac_pos : 0 < alpha_star * c_adv := by linarith
  have hchi_ac : (1 / 2) * (alpha_star * c_adv) < chi * (alpha_star * c_adv) :=
    mul_lt_mul_of_pos_right hchi hac_pos
  exact ⟨by linarith, by linarith, h1m_nn, by linarith⟩

/-- **CG_04 (Graceful Voluntary Blast-Radius Step-Down Contracts Exposure & Drag — Layer C).** -/
theorem cg_graceful_voluntary_blast_radius_stepdown_contracts_exposure_and_drag
    (R_lo R_hi s_max alpha0 c_hon b_pay : ℝ)
    (hlo : 1 ≤ R_lo)
    (hstep : R_lo < R_hi)
    (hs : 0 < s_max)
    (ha : 0 < alpha0)
    (hc : 0 < c_hon)
    (hnet : alpha0 * c_hon < b_pay) :
    R_lo * s_max < R_hi * s_max ∧
    (R_lo * alpha0) * c_hon < (R_hi * alpha0) * c_hon ∧
    b_pay - alpha0 * c_hon ≤ R_lo * b_pay - (R_lo * alpha0) * c_hon ∧
    0 < R_lo * b_pay - (R_lo * alpha0) * c_hon := by
  have hac_pos : 0 < alpha0 * c_hon := mul_pos ha hc
  have hdrag : R_lo * (alpha0 * c_hon) < R_hi * (alpha0 * c_hon) :=
    mul_lt_mul_of_pos_right hstep hac_pos
  have hmargin : 0 < b_pay - alpha0 * c_hon := by linarith
  have hlo_margin : 1 * (b_pay - alpha0 * c_hon) ≤ R_lo * (b_pay - alpha0 * c_hon) :=
    mul_le_mul_of_nonneg_right hlo (le_of_lt hmargin)
  refine ⟨mul_lt_mul_of_pos_right hstep hs, ?_, ?_, ?_⟩
  · linarith
  · linarith
  · linarith

private def cgFiveLayerGraph : OneLawHypergraph 6 :=
  ⟨fun k =>
    if k = (0 : Fin 6) then [⟨.pos, 8, [0, 0]⟩]
    else if k = (1 : Fin 6) then [⟨.pos, 8, [1, 1]⟩]
    else if k = (2 : Fin 6) then [⟨.zero, 8, [1]⟩, ⟨.zero, 8, [3]⟩]
    else if k = (3 : Fin 6) then [⟨.pos, 8, [3, 3]⟩]
    else if k = (4 : Fin 6) then [⟨.pos, 8, [4, 4]⟩, ⟨.zero, 1, [2]⟩]
    else [⟨.pos, 8, [4, 5]⟩]⟩

private lemma cg_five_layer_step_0123
    {g gL tau : ℝ} (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000)
    {ut zt : Fin 6 → ℝ}
    (hu0 : ut 0 = 0) (hu1 : ut 1 = 0) (hu2 : ut 2 = 3 / 2) (hu3 : ut 3 = 0)
    (ih0 : 3 / 4 ≤ zt 0) (ih1 : 3 / 4 ≤ zt 1) (ih3 : 3 / 4 ≤ zt 3) :
    3 / 4 ≤ ol1Step g gL tau cgFiveLayerGraph ut zt 0 ∧
    3 / 4 ≤ ol1Step g gL tau cgFiveLayerGraph ut zt 1 ∧
    0 ≤ ol1Step g gL tau cgFiveLayerGraph ut zt 2 ∧
    ol1Step g gL tau cgFiveLayerGraph ut zt 2 ≤ 1 / 4 ∧
    3 / 4 ≤ ol1Step g gL tau cgFiveLayerGraph ut zt 3 := by
  have h0_nn : 0 ≤ zt 0 := by linarith [ih0]
  have h1_nn : 0 ≤ zt 1 := by linarith [ih1]
  have h3_nn : 0 ≤ zt 3 := by linarith [ih3]
  have hT0 : ol1Target g gL cgFiveLayerGraph ut zt 0 =
      ((11 / 4 : ℝ) * (zt 0) ^ 2) / (1 / 2 + (11 / 4 : ℝ) * (zt 0) ^ 2) := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG : cgFiveLayerGraph.incoming 0 = [⟨.pos, 8, [0, 0]⟩] := rfl
    rw [hG, hu0]
    simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h0_nn, hg, hgL]
    congr 1 <;> ring
  have hT1 : ol1Target g gL cgFiveLayerGraph ut zt 1 =
      ((11 / 4 : ℝ) * (zt 1) ^ 2) / (1 / 2 + (11 / 4 : ℝ) * (zt 1) ^ 2) := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG : cgFiveLayerGraph.incoming 1 = [⟨.pos, 8, [1, 1]⟩] := rfl
    rw [hG, hu1]
    simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h1_nn, hg, hgL]
    congr 1 <;> ring
  have hT3 : ol1Target g gL cgFiveLayerGraph ut zt 3 =
      ((11 / 4 : ℝ) * (zt 3) ^ 2) / (1 / 2 + (11 / 4 : ℝ) * (zt 3) ^ 2) := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG : cgFiveLayerGraph.incoming 3 = [⟨.pos, 8, [3, 3]⟩] := rfl
    rw [hG, hu3]
    simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h3_nn, hg, hgL]
    congr 1 <;> ring
  have hT2 : ol1Target g gL cgFiveLayerGraph ut zt 2 =
      (3 / 2 : ℝ) / (2 + (11 / 4 : ℝ) * (zt 1 + zt 3)) := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG : cgFiveLayerGraph.incoming 2 = [⟨.zero, 8, [1]⟩, ⟨.zero, 8, [3]⟩] := rfl
    rw [hG, hu2]
    have habs32 : |(3 / 2 : ℝ)| = 3 / 2 := by norm_num
    simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h1_nn, abs_of_nonneg h3_nn, habs32, hg, hgL]
    congr 1; ring
  have hy0 : (3 / 4 : ℝ) + 1 / 1000 ≤ ol1Target g gL cgFiveLayerGraph ut zt 0 := by
    have hsq : (9 / 16 : ℝ) ≤ (zt 0) ^ 2 := by nlinarith [ih0]
    have hden : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 0) ^ 2 := by linarith [hsq]
    rw [hT0, le_div_iff₀ hden]; linarith [hsq]
  have hy1 : (3 / 4 : ℝ) + 1 / 1000 ≤ ol1Target g gL cgFiveLayerGraph ut zt 1 := by
    have hsq : (9 / 16 : ℝ) ≤ (zt 1) ^ 2 := by nlinarith [ih1]
    have hden : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 1) ^ 2 := by linarith [hsq]
    rw [hT1, le_div_iff₀ hden]; linarith [hsq]
  have hy3 : (3 / 4 : ℝ) + 1 / 1000 ≤ ol1Target g gL cgFiveLayerGraph ut zt 3 := by
    have hsq : (9 / 16 : ℝ) ≤ (zt 3) ^ 2 := by nlinarith [ih3]
    have hden : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 3) ^ 2 := by linarith [hsq]
    rw [hT3, le_div_iff₀ hden]; linarith [hsq]
  have hden2 : 0 < (2 : ℝ) + (11 / 4 : ℝ) * (zt 1 + zt 3) := by linarith [ih1, ih3]
  have hy2_nn : 0 ≤ ol1Target g gL cgFiveLayerGraph ut zt 2 := by
    rw [hT2]; exact div_nonneg (by norm_num) (le_of_lt hden2)
  have hy2_ub : ol1Target g gL cgFiveLayerGraph ut zt 2 ≤ 1 / 4 := by
    rw [hT2, div_le_iff₀ hden2]; linarith [ih1, ih3]
  exact ⟨
    cg_shrinkTau_ge_of_add_le (by norm_num) (by linarith [hy0, htau1]),
    cg_shrinkTau_ge_of_add_le (by norm_num) (by linarith [hy1, htau1]),
    cg_shrinkTau_nonneg_of_nonneg htau0 hy2_nn,
    le_trans (cg_shrinkTau_le_self_of_nonneg htau0 hy2_nn) hy2_ub,
    cg_shrinkTau_ge_of_add_le (by norm_num) (by linarith [hy3, htau1])
  ⟩

private lemma cg_five_layer_step_45
    {g gL tau : ℝ} (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau1 : tau ≤ 1 / 1000)
    {ut zt : Fin 6 → ℝ}
    (hu4 : ut 4 = 0) (hu5 : ut 5 = 0)
    (ih20 : 0 ≤ zt 2) (ih21 : zt 2 ≤ 1 / 4)
    (ih4 : 2 / 3 ≤ zt 4) (ih5 : 2 / 3 ≤ zt 5) :
    2 / 3 ≤ ol1Step g gL tau cgFiveLayerGraph ut zt 4 ∧
    2 / 3 ≤ ol1Step g gL tau cgFiveLayerGraph ut zt 5 := by
  have h4_nn : 0 ≤ zt 4 := by linarith [ih4]
  have h5_nn : 0 ≤ zt 5 := by linarith [ih5]
  have hT4 : ol1Target g gL cgFiveLayerGraph ut zt 4 =
      ((11 / 4 : ℝ) * (zt 4) ^ 2) / (1 / 2 + (11 / 4 : ℝ) * (zt 4) ^ 2 + (11 / 32 : ℝ) * zt 2) := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG : cgFiveLayerGraph.incoming 4 = [⟨.pos, 8, [4, 4]⟩, ⟨.zero, 1, [2]⟩] := rfl
    rw [hG, hu4]
    simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h4_nn, abs_of_nonneg ih20, hg, hgL]
    congr 1 <;> ring
  have hT5 : ol1Target g gL cgFiveLayerGraph ut zt 5 =
      ((11 / 4 : ℝ) * (zt 4 * zt 5)) / (1 / 2 + (11 / 4 : ℝ) * (zt 4 * zt 5)) := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG : cgFiveLayerGraph.incoming 5 = [⟨.pos, 8, [4, 5]⟩] := rfl
    rw [hG, hu5]
    simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h4_nn, abs_of_nonneg h5_nn, hg, hgL]
    congr 1 <;> ring
  have hy4 : (2 / 3 : ℝ) + 1 / 1000 ≤ ol1Target g gL cgFiveLayerGraph ut zt 4 := by
    have hsq4 : (4 / 9 : ℝ) ≤ (zt 4) ^ 2 := by nlinarith [ih4]
    have hden4 : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 4) ^ 2 + (11 / 32 : ℝ) * zt 2 := by linarith [hsq4, ih20]
    rw [hT4, le_div_iff₀ hden4]; linarith [hsq4, ih21]
  have hy5 : (2 / 3 : ℝ) + 1 / 1000 ≤ ol1Target g gL cgFiveLayerGraph ut zt 5 := by
    have hprod : (4 / 9 : ℝ) ≤ zt 4 * zt 5 := by nlinarith [ih4, ih5]
    have hden5 : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 4 * zt 5) := by linarith [hprod]
    rw [hT5, le_div_iff₀ hden5]; linarith [hprod]
  exact ⟨
    cg_shrinkTau_ge_of_add_le (by norm_num) (by linarith [hy4, htau1]),
    cg_shrinkTau_ge_of_add_le (by norm_num) (by linarith [hy5, htau1])
  ⟩

/-- **CG_05 (Five-Layer Closed-Loop Governor All-Time Safety, TTP Integrity & Zero Leaf Calcification — Layer A).** -/
theorem cg_five_layer_closed_loop_governor_all_time_safety_ttp_and_zero_leaf_calcification
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000)
    (u : ℕ → Fin 6 → ℝ) (z0 : Fin 6 → ℝ)
    (hu : ∀ t, u t 0 = 0 ∧ u t 1 = 0 ∧ u t 2 = 3 / 2 ∧ u t 3 = 0 ∧ u t 4 = 0 ∧ u t 5 = 0)
    (hz0 : 3 / 4 ≤ z0 0) (hz1 : 3 / 4 ≤ z0 1)
    (hz20 : 0 ≤ z0 2) (hz21 : z0 2 ≤ 1 / 4)
    (hz3 : 3 / 4 ≤ z0 3) (hz4 : 2 / 3 ≤ z0 4) (hz5 : 2 / 3 ≤ z0 5) (t : ℕ) :
    let G : OneLawHypergraph 6 :=
      ⟨fun k =>
        if k = (0 : Fin 6) then [⟨.pos, 8, [0, 0]⟩]
        else if k = (1 : Fin 6) then [⟨.pos, 8, [1, 1]⟩]
        else if k = (2 : Fin 6) then [⟨.zero, 8, [1]⟩, ⟨.zero, 8, [3]⟩]
        else if k = (3 : Fin 6) then [⟨.pos, 8, [3, 3]⟩]
        else if k = (4 : Fin 6) then [⟨.pos, 8, [4, 4]⟩, ⟨.zero, 1, [2]⟩]
        else [⟨.pos, 8, [4, 5]⟩]⟩
    3 / 4 ≤ ol1Iter g gL tau G u z0 t 0 ∧
    3 / 4 ≤ ol1Iter g gL tau G u z0 t 1 ∧
    0 ≤ ol1Iter g gL tau G u z0 t 2 ∧
    ol1Iter g gL tau G u z0 t 2 ≤ 1 / 4 ∧
    3 / 4 ≤ ol1Iter g gL tau G u z0 t 3 ∧
    2 / 3 ≤ ol1Iter g gL tau G u z0 t 4 ∧
    2 / 3 ≤ ol1Iter g gL tau G u z0 t 5 := by
  change
    3 / 4 ≤ ol1Iter g gL tau cgFiveLayerGraph u z0 t 0 ∧
    3 / 4 ≤ ol1Iter g gL tau cgFiveLayerGraph u z0 t 1 ∧
    0 ≤ ol1Iter g gL tau cgFiveLayerGraph u z0 t 2 ∧
    ol1Iter g gL tau cgFiveLayerGraph u z0 t 2 ≤ 1 / 4 ∧
    3 / 4 ≤ ol1Iter g gL tau cgFiveLayerGraph u z0 t 3 ∧
    2 / 3 ≤ ol1Iter g gL tau cgFiveLayerGraph u z0 t 4 ∧
    2 / 3 ≤ ol1Iter g gL tau cgFiveLayerGraph u z0 t 5
  induction t with
  | zero =>
    simp only [ol1Iter]
    exact ⟨hz0, hz1, hz20, hz21, hz3, hz4, hz5⟩
  | succ t ih =>
    rcases ih with ⟨ih0, ih1, ih20, ih21, ih3, ih4, ih5⟩
    rcases hu t with ⟨hu0, hu1, hu2, hu3, hu4, hu5⟩
    rcases cg_five_layer_step_0123 hg hgL htau0 htau1 hu0 hu1 hu2 hu3 ih0 ih1 ih3 with
      ⟨s0, s1, s20, s21, s3⟩
    rcases cg_five_layer_step_45 hg hgL htau1 hu4 hu5 ih20 ih21 ih4 ih5 with ⟨s4, s5⟩
    simp only [ol1Iter]
    exact ⟨s0, s1, s20, s21, s3, s4, s5⟩

/-- **CG_06 (Prospective Cliff Escrow Preserves Headroom Strictly Below `6/11` — Layer C).** -/
theorem cg_prospective_cliff_escrow_preserves_headroom_below_six_elevenths
    (s_cur delta_s : ℝ)
    (hs : s_cur < 6 / 11)
    (hd : 0 ≤ delta_s) :
    let s_next := s_cur + (if 6 / 11 ≤ s_cur + delta_s then 0 else delta_s)
    s_cur ≤ s_next ∧ s_next < 6 / 11 := by
  dsimp only
  split_ifs with hcliff
  · exact ⟨by linarith, by linarith⟩
  · push Not at hcliff
    exact ⟨by linarith, hcliff⟩

/-! ## §2. Rung 123 — Cost-Strain Structural Quotient Soundness & Counterfactual Savings -/

/-- **CG_07 (Turn-Block Structural Quotient & Upstream Back-Shift Exact Strain Conservation — Layer C).** -/
theorem cg_turn_block_quotient_and_backshift_exact_strain_conservation
    {B K : ℕ} (q : Fin B → Fin K → ℝ) (gamma q_exp : ℝ)
    (hq : ∀ b k, 0 ≤ q b k)
    (hg : 0 ≤ gamma)
    (he : 0 ≤ q_exp) :
    ((∑ b : Fin B, ∑ k : Fin K, q b k) - gamma * q_exp) + gamma * q_exp =
      ∑ p : Fin B × Fin K, q p.1 p.2 ∧
    0 ≤ (∑ p : Fin B × Fin K, q p.1 p.2) + gamma * q_exp := by
  have hprod : (∑ b : Fin B, ∑ k : Fin K, q b k) = ∑ p : Fin B × Fin K, q p.1 p.2 :=
    (Fintype.sum_prod_type (fun p : Fin B × Fin K => q p.1 p.2)).symm
  have hsum_nn : 0 ≤ ∑ p : Fin B × Fin K, q p.1 p.2 :=
    Finset.sum_nonneg (fun p _ => hq p.1 p.2)
  have hge_nn : 0 ≤ gamma * q_exp := mul_nonneg hg he
  exact ⟨by linarith [hprod], by linarith [hsum_nn, hge_nn]⟩

/-- **CG_08 (Turn-Block Structural Quotient Missing-Verification Chord Separation — Layer C).** -/
theorem cg_turn_block_quotient_missing_verification_chord_separation
    (m_mut c_ver : ℝ)
    (hm : 0 < m_mut)
    (hc : c_ver ≤ 1 / 2) :
    m_mut * (1 - (1 : ℝ)) = 0 ∧
    (1 / 2) * m_mut ≤ m_mut * (1 - c_ver) ∧
    0 < m_mut * (1 - c_ver) := by
  have h1mc : 1 / 2 ≤ 1 - c_ver := by linarith
  have hmul : m_mut * (1 / 2) ≤ m_mut * (1 - c_ver) :=
    mul_le_mul_of_nonneg_left h1mc (le_of_lt hm)
  exact ⟨by ring, by linarith, by linarith⟩

/-- **CG_09 (Turn-Block Structural Quotient Prospective Cliff Substep Witness & Divisive Gain Depression — Layer C).** -/
theorem cg_turn_block_quotient_prospective_cliff_substep_witness_and_gain_depression
    (s_base d1 d2 g g_L u : ℝ)
    (hs : s_base < 6 / 11)
    (hd1 : 0 < d1)
    (hd2 : 0 ≤ d2)
    (hbreach : 6 / 11 ≤ s_base + (d1 + d2))
    (hg : 0 < g)
    (hgL : 0 < g_L)
    (hu : 0 < u) :
    0 < (6 / 11 - s_base) / 2 ∧
    ((6 / 11 - s_base) / 2 ≤ d1 ∨ (6 / 11 - s_base) / 2 ≤ d2) ∧
    u / (g_L + g * (d1 + d2)) < u / g_L := by
  have hhalf_pos : 0 < (6 / 11 - s_base) / 2 := by linarith
  have hor : (6 / 11 - s_base) / 2 ≤ d1 ∨ (6 / 11 - s_base) / 2 ≤ d2 := by
    by_contra hnot
    push Not at hnot
    rcases hnot with ⟨h1, h2⟩
    linarith
  have hgd_pos : 0 < g * (d1 + d2) := mul_pos hg (by linarith)
  have hden_lt : g_L < g_L + g * (d1 + d2) := by linarith
  have hdiv : u / (g_L + g * (d1 + d2)) < u / g_L :=
    div_lt_div_of_pos_left hu hgL hden_lt
  exact ⟨hhalf_pos, hor, hdiv⟩

/-- **CG_10 (Quotient Schematic Bounded Studio Bench Size & Tenfold Event Compression — Layer C).** -/
theorem cg_quotient_schematic_bounded_bench_size_and_tenfold_compression
    (N A : ℝ)
    (hN : 200 ≤ N)
    (hA0 : 4 ≤ A)
    (hA1 : A ≤ 8) :
    12 ≤ 2 * A + 4 ∧
    2 * A + 4 ≤ 20 ∧
    10 ≤ N / (2 * A + 4) := by
  have hlo : 12 ≤ 2 * A + 4 := by linarith
  have hhi : 2 * A + 4 ≤ 20 := by linarith
  have hpos : 0 < 2 * A + 4 := by linarith
  have hdiv : 10 ≤ N / (2 * A + 4) := by
    rw [le_div_iff₀ hpos]
    linarith
  exact ⟨hlo, hhi, hdiv⟩

/-- **CG_11 (Compiled Quotient Cost-Strain Schematic Care vs. Strain-Export Bifurcation — Layer A).** -/
theorem cg_compiled_quotient_cost_strain_schematic_care_vs_export_bifurcation
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 4 :=
      ⟨fun k => if k = (3 : Fin 4) then [⟨.pos, 8, [0, 1]⟩, ⟨.zero, 8, [2]⟩] else []⟩
    let u : Fin 4 → ℝ := fun _ => 0
    let z_care : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 4 / 5 else 0
    let z_exp : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 2 then 4 / 5 else if k = 1 then 1 / 4 else 0
    3 / 4 < ol1Step g gL tau G u z_care 3 ∧
    ol1Step g gL tau G u z_exp 3 < 4 / 11 := by
  dsimp only
  set G : OneLawHypergraph 4 :=
    ⟨fun k => if k = (3 : Fin 4) then [⟨.pos, 8, [0, 1]⟩, ⟨.zero, 8, [2]⟩] else []⟩
  set u : Fin 4 → ℝ := fun _ => 0
  set z_care : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 4 / 5 else 0
  set z_exp : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 2 then 4 / 5 else if k = 1 then 1 / 4 else 0
  have hT_care : ol1Target g gL G u z_care 3 = (88 : ℝ) / 113 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG3 : G.incoming 3 = [⟨.pos, 8, [0, 1]⟩, ⟨.zero, 8, [2]⟩] := by simp [G]
    rw [hG3]
    simp [OneLawTerm.evalProd, TermSign.toReal, u, z_care, hg, hgL]
    norm_num
  have hT_exp : ol1Target g gL G u z_exp 3 = (11 : ℝ) / 65 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG3 : G.incoming 3 = [⟨.pos, 8, [0, 1]⟩, ⟨.zero, 8, [2]⟩] := by simp [G]
    rw [hG3]
    simp [OneLawTerm.evalProd, TermSign.toReal, u, z_exp, hg, hgL]
    norm_num
  have h_care : 3 / 4 < ol1Step g gL tau G u z_care 3 := by
    have hge : (77 / 100 : ℝ) ≤ ol1Step g gL tau G u z_care 3 := by
      rw [ol1Step, hT_care]
      exact cg_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith
  have h_exp : ol1Step g gL tau G u z_exp 3 < 4 / 11 := by
    calc ol1Step g gL tau G u z_exp 3
        ≤ ol1Target g gL G u z_exp 3 :=
          cg_shrinkTau_le_self_of_nonneg htau0 (by rw [hT_exp]; norm_num)
      _ = (11 : ℝ) / 65 := hT_exp
      _ < 4 / 11 := by norm_num
  exact ⟨h_care, h_exp⟩

/-- **CG_12 (Closed-Loop Counterfactual Interception Wasted-Turn Savings & Catastrophe Contraction — Layer C).** -/
theorem cg_closed_loop_counterfactual_interception_turn_savings_and_catastrophe_reduction
    (T_raw t_int delta_lead p_cat r_catch : ℝ)
    (hlead : 0 < delta_lead)
    (hint : t_int ≤ T_raw - delta_lead)
    (hp : 0 < p_cat)
    (hr0 : 0 < r_catch)
    (hr1 : r_catch ≤ 1) :
    0 < T_raw - t_int ∧
    delta_lead ≤ T_raw - t_int ∧
    0 ≤ (1 - r_catch) * p_cat ∧
    (1 - r_catch) * p_cat < p_cat := by
  have h1mr_nn : 0 ≤ 1 - r_catch := by linarith
  have h1mr_lt : 1 - r_catch < 1 := by linarith
  have hcat_lt : (1 - r_catch) * p_cat < 1 * p_cat :=
    mul_lt_mul_of_pos_right h1mr_lt hp
  exact ⟨by linarith, by linarith, mul_nonneg h1mr_nn (le_of_lt hp), by linarith⟩

end TheiaSwarms.Wave17ConstitutionalGovernor
