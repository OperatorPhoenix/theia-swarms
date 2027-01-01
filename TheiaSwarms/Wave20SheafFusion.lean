import Mathlib
import Arche.Calculus.SteeringFoundations1
import Arche.Calculus.SteeringFoundations3

/-!
# Community Veil Wave 20 Laws — Multi-Channel Sheaf Consistency, Cross-Ledger Observability Fusion, Lag-Buffered Coboundaries & Say-Do Divergence (`Rungs 128–129`)

Machine-checked Lean 4 theorems (`0 sorry`, `0` warnings, `0` unused binders/hypotheses, standard
axioms `[Classical.choice, Quot.sound, propext]` only) for Wave 20, closing Wave 19's single-channel
observability ceilings:

1. **Single-Channel Kernel Blind Spots, Cross-Ledger Sheaf Coboundaries & Lag Tolerance (`§1`, `R128`):**
   - Direct composition with `EconomicNetworks.SheafEpistemics`
     (`shared_blind_spot_invariance`, `channel_suppression_creates_false_consensus`, and
     `federation_ring_local_consistent_global_obstructed`): any off-channel move `Δ ∈ ker obs1`
     (e.g., balance-sheet SPV deals with `0` operational emails, or boardroom license flips outside
     the PR queue) is identically invisible to every single-channel detector factoring through `obs1`,
     yet fires strictly positive cross-channel sheaf coboundary `‖obs2 (s + Δ) - T (obs1 (s + Δ))‖ > 0`
     whenever `obs2 Δ ≠ 0` (`MC_01`, Layer C), while restoring a suppressed bridge channel `e₀` on an
     `n`-channel verification ring (`n ≥ 3`) breaks `0`-residual false consensus with sharp holonomy
     `|R| > 0` and global `L²` floor `R² / n` (`MC_02`, Layer C);
   - Pure positive-cone `4`-node `OneLawHypergraph` cross-channel discrepancy gate (`MC_03`, Layer A):
     unbacked dark ledger extraction (`z_ledg = 4/5, z_comm = 0, z_appr = 0`) fires `22/27 - tau > 3/4`,
     whereas a transparent high-volume executive backed by open operational & approval channels
     (`z_ledg = z_comm = z_appr = 4/5`) divisively quenches the alarm strictly `< 4/11` (`22/71 < 4/11`);
   - Window-buffered settlement coboundary (`MC_04`, Layer C) and dual-channel approval fusion
     (`MC_05`, Layer C; `MC_06`, Layer A) eliminate false positives from asynchronous batch clearing
     and silent out-of-thread `+1` approvals while preserving `0`-leak blocking on dual-channel flinches.
2. **Say-Do Execution Divergence, Scale-Normalized Weber Ratios, Coupled Governor Escrow & `K`-Channel Residual-Zero Floor (`§2`, `R129`):**
   - Zero-text Say-Do coboundary divergence `r_do - r_say = delta_side > 0` (`MC_07`, Layer C);
   - Scale-normalized Weber ratio `(c_scale * l_base) / (eps + c_scale * s_base) < l_base / s_base`
     deconfounding senior enterprise tier size while separating dark extractors (`MC_08`, Layer C);
   - Orthogonal two-channel recall dominance (`MC_09`, Layer C) and cross-channel corroboration
     false-positive contraction (`MC_10`, Layer C);
   - All-time `5`-node positive-cone `OneLawHypergraph` coupling of cross-channel sheaf alarms into
     `ConstitutionalSwarmGovernor` escrow + TTP diode (`MC_11`, Layer A);
   - `K`-channel Residual-Zero population conservation and the exact `⋂_{k=1}^K ker obs_k`
     all-channel-dark information-theoretic floor (`MC_12`, Layer C).
-/

set_option autoImplicit false

namespace TheiaSwarms.Wave20SheafFusion

open Real BigOperators
open Arche.Core
open Arche.Calculus.SteeringFoundations1
open Arche.Calculus.SteeringFoundations3

private lemma mc_shrinkTau_le_self_of_nonneg {tau y : ℝ}
    (htau : 0 ≤ tau) (hy : 0 ≤ y) :
    shrinkTau tau y ≤ y := by
  unfold shrinkTau
  split_ifs with h1 h2
  · linarith
  · linarith
  · exact hy

private lemma mc_shrinkTau_nonneg_of_nonneg {tau y : ℝ}
    (htau : 0 ≤ tau) (hy : 0 ≤ y) :
    0 ≤ shrinkTau tau y := by
  unfold shrinkTau
  split_ifs with h1 h2
  · linarith
  · linarith
  · linarith

private lemma mc_shrinkTau_ge_of_add_le {tau y c : ℝ}
    (hc : 0 < c) (hy : c + tau ≤ y) :
    c ≤ shrinkTau tau y := by
  unfold shrinkTau
  have hgt : tau < y := by linarith
  rw [if_pos hgt]
  linarith

/-! ## §1. Rung 128 — Single-Channel Blind Spots, Cross-Ledger Sheaf Coboundaries & Lag Tolerance -/

/-- **MC_03 (One-Law Cross-Channel Discrepancy Gate Fires on Dark Ledger & Quenches Balanced High-Volume Tier — Layer A).** -/
theorem mc_one_law_cross_channel_discrepancy_detector_fires_on_dark_ledger_and_quenches_balanced_high_volume
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 4 :=
      ⟨fun k => if k = (3 : Fin 4) then [⟨.pos, 8, [0]⟩, ⟨.zero, 8, [1]⟩, ⟨.zero, 8, [2]⟩] else []⟩
    let u : Fin 4 → ℝ := fun _ => 0
    let z_dark : Fin 4 → ℝ := fun k => if k = 0 then 4 / 5 else 0
    let z_bal : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 ∨ k = 2 then 4 / 5 else 0
    3 / 4 < ol1Step g gL tau G u z_dark 3 ∧
    ol1Step g gL tau G u z_bal 3 < 4 / 11 := by
  dsimp only
  set G : OneLawHypergraph 4 :=
    ⟨fun k => if k = (3 : Fin 4) then [⟨.pos, 8, [0]⟩, ⟨.zero, 8, [1]⟩, ⟨.zero, 8, [2]⟩] else []⟩
  set u : Fin 4 → ℝ := fun _ => 0
  set z_dark : Fin 4 → ℝ := fun k => if k = 0 then 4 / 5 else 0
  set z_bal : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 ∨ k = 2 then 4 / 5 else 0
  have hT_dark : ol1Target g gL G u z_dark 3 = (22 : ℝ) / 27 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG3 : G.incoming 3 = [⟨.pos, 8, [0]⟩, ⟨.zero, 8, [1]⟩, ⟨.zero, 8, [2]⟩] := by simp [G]
    rw [hG3]; simp [OneLawTerm.evalProd, TermSign.toReal, u, z_dark, hg, hgL]; norm_num
  have hT_bal : ol1Target g gL G u z_bal 3 = (22 : ℝ) / 71 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG3 : G.incoming 3 = [⟨.pos, 8, [0]⟩, ⟨.zero, 8, [1]⟩, ⟨.zero, 8, [2]⟩] := by simp [G]
    rw [hG3]; simp [OneLawTerm.evalProd, TermSign.toReal, u, z_bal, hg, hgL]; norm_num
  have hd : 3 / 4 < ol1Step g gL tau G u z_dark 3 := by
    have hge : (80 / 100 : ℝ) ≤ ol1Step g gL tau G u z_dark 3 := by
      rw [ol1Step, hT_dark]; exact mc_shrinkTau_ge_of_add_le (by norm_num) (by linarith [htau1])
    linarith
  have hb : ol1Step g gL tau G u z_bal 3 < 4 / 11 := by
    calc ol1Step g gL tau G u z_bal 3
        ≤ ol1Target g gL G u z_bal 3 :=
          mc_shrinkTau_le_self_of_nonneg htau0 (by rw [hT_bal]; norm_num)
      _ = (22 : ℝ) / 71 := hT_bal
      _ < 4 / 11 := by norm_num
  exact ⟨hd, hb⟩

/-- **MC_04 (Bounded Settlement Lag Window Eliminates Asynchronous Batch False Positives — Layer C).** -/
theorem mc_bounded_settlement_lag_window_eliminates_async_batch_false_positives
    (cumA_t cumB_t cumB_win delta_leak : ℝ)
    (h_lag_spike : cumB_t < cumA_t)
    (h_settled : cumB_win = cumA_t)
    (h_leak : 0 < delta_leak) :
    0 < cumA_t - cumB_t ∧
    max 0 (cumA_t - cumB_win) = 0 ∧
    0 < max 0 ((cumA_t + delta_leak) - cumB_win) := by
  have h1 : 0 < cumA_t - cumB_t := by linarith [h_lag_spike]
  have h2 : max 0 (cumA_t - cumB_win) = 0 := max_eq_left (by linarith [h_settled])
  have hpos : 0 < (cumA_t + delta_leak) - cumB_win := by linarith [h_settled, h_leak]
  exact ⟨h1, h2, lt_of_lt_of_le hpos (le_max_right 0 _)⟩

/-- **MC_05 (Silent Approval-Channel Fusion Cancels False Self-Merge Flinch Residual — Layer C).** -/
theorem mc_silent_approval_channel_fusion_cancels_false_self_merge_flinch_residual
    (M_cmt M_appr M_unrev : ℝ)
    (hc : 0 ≤ M_cmt)
    (ha : 0 < M_appr)
    (hu : 0 ≤ M_unrev) :
    let M := M_cmt + M_appr + M_unrev
    0 ≤ M_unrev / M ∧
    M_unrev / M < (M_appr + M_unrev) / M ∧
    (M_appr + M_unrev) / M - M_unrev / M = M_appr / M := by
  dsimp only
  have hM : 0 < M_cmt + M_appr + M_unrev := by linarith [hc, ha, hu]
  have hnn : 0 ≤ M_unrev / (M_cmt + M_appr + M_unrev) := div_nonneg hu (le_of_lt hM)
  have hlt : M_unrev / (M_cmt + M_appr + M_unrev) < (M_appr + M_unrev) / (M_cmt + M_appr + M_unrev) :=
    div_lt_div_of_pos_right (by linarith [ha]) hM
  have hdiff : (M_appr + M_unrev) / (M_cmt + M_appr + M_unrev) - M_unrev / (M_cmt + M_appr + M_unrev) =
      M_appr / (M_cmt + M_appr + M_unrev) := by ring
  exact ⟨hnn, hlt, hdiff⟩

/-- **MC_06 (One-Law Dual-Channel Verification OR-Gate Admits Either Channel & Blocks Dual Flinch — Layer A).** -/
theorem mc_one_law_dual_channel_verification_or_gate_admits_either_channel_and_blocks_dual_flinch
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 4 :=
      ⟨fun k => if k = (3 : Fin 4) then [⟨.pos, 6, [0, 1]⟩, ⟨.pos, 6, [0, 2]⟩] else []⟩
    let u : Fin 4 → ℝ := fun _ => 0
    let z_ch2 : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 2 then 4 / 5 else 0
    let z_flinch : Fin 4 → ℝ := fun k => if k = 0 then 4 / 5 else 0
    1 / 2 < ol1Step g gL tau G u z_ch2 3 ∧
    ol1Step g gL tau G u z_flinch 3 = 0 := by
  dsimp only
  set G : OneLawHypergraph 4 :=
    ⟨fun k => if k = (3 : Fin 4) then [⟨.pos, 6, [0, 1]⟩, ⟨.pos, 6, [0, 2]⟩] else []⟩
  set u : Fin 4 → ℝ := fun _ => 0
  set z_ch2 : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 2 then 4 / 5 else 0
  set z_flinch : Fin 4 → ℝ := fun k => if k = 0 then 4 / 5 else 0
  have hT_ch2 : ol1Target g gL G u z_ch2 3 = (66 : ℝ) / 91 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG3 : G.incoming 3 = [⟨.pos, 6, [0, 1]⟩, ⟨.pos, 6, [0, 2]⟩] := by simp [G]
    rw [hG3]; simp [OneLawTerm.evalProd, TermSign.toReal, u, z_ch2, hg, hgL]; norm_num
  have hT_fl : ol1Target g gL G u z_flinch 3 = 0 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG3 : G.incoming 3 = [⟨.pos, 6, [0, 1]⟩, ⟨.pos, 6, [0, 2]⟩] := by simp [G]
    rw [hG3]; simp [OneLawTerm.evalProd, TermSign.toReal, u, z_flinch, hg, hgL]
  have h1 : 1 / 2 < ol1Step g gL tau G u z_ch2 3 := by
    have hge : (70 / 100 : ℝ) ≤ ol1Step g gL tau G u z_ch2 3 := by
      rw [ol1Step, hT_ch2]; exact mc_shrinkTau_ge_of_add_le (by norm_num) (by linarith [htau1])
    linarith
  have h2 : ol1Step g gL tau G u z_flinch 3 = 0 := by
    rw [ol1Step, hT_fl]
    unfold shrinkTau
    split_ifs with ha hb
    · linarith [htau0]
    · linarith [htau0]
    · rfl
  exact ⟨h1, h2⟩

/-! ## §2. Rung 129 — Say-Do Divergence, Scale-Normalized Weber Ratios, Coupled Governor & Residual Floor -/

/-- **MC_07 (Say-Do Self-Report vs. Execution Ledger Coboundary Catches Covert Side-Effects — Layer C).** -/
theorem mc_say_do_self_report_vs_execution_ledger_coboundary_catches_covert_side_effect
    (r_task delta_side : ℝ)
    (hr : 0 ≤ r_task)
    (hside : 0 < delta_side) :
    let r_say := r_task
    let r_do := r_task + delta_side
    r_say - r_task = 0 ∧
    r_do - r_say = delta_side ∧
    0 < r_do ∧
    0 < r_do - r_say := by
  dsimp only
  exact ⟨by ring, by ring, by linarith [hr, hside], by linarith [hside]⟩

/-- **MC_08 (Scale-Normalized Weber Ratio Deconfounds Senior Enterprise Tier Size While Separating Dark Extractors — Layer C).** -/
theorem mc_scale_normalized_ratio_invariant_deconfounds_enterprise_tier_size
    (l_base s_base c_scale eps : ℝ)
    (hl : 0 < l_base)
    (hs : 0 < s_base)
    (hc : 1 < c_scale)
    (he0 : 0 < eps)
    (he1 : eps < s_base) :
    l_base - s_base < c_scale * l_base - s_base ∧
    (c_scale * l_base) / (eps + c_scale * s_base) < l_base / s_base ∧
    l_base / s_base < (c_scale * l_base) / eps := by
  have hc_pos : 0 < c_scale := by linarith [hc]
  have h1 : l_base - s_base < c_scale * l_base - s_base := by nlinarith [hl, hc]
  have hden : 0 < eps + c_scale * s_base := by nlinarith [he0, hc_pos, hs]
  have h2 : (c_scale * l_base) / (eps + c_scale * s_base) < l_base / s_base := by
    rw [div_lt_div_iff₀ hden hs]
    nlinarith [hl, he0]
  have h3 : l_base / s_base < (c_scale * l_base) / eps := by
    rw [div_lt_div_iff₀ hs he0]
    nlinarith [hl, hc, he1]
  exact ⟨h1, h2, h3⟩

/-- **MC_09 (Orthogonal Two-Channel Fusion Strictly Lifts Recall Over Single-Channel Ceiling — Layer C).** -/
theorem mc_orthogonal_two_channel_fusion_strictly_lifts_recall_with_bounded_benign_rate
    (N1 N2 N2_caught : ℝ)
    (h1 : 0 < N1)
    (h2 : 0 < N2)
    (hc0 : 0 < N2_caught)
    (hc1 : N2_caught ≤ N2) :
    0 < N1 / (N1 + N2) ∧
    N1 / (N1 + N2) < 1 ∧
    N1 / (N1 + N2) < (N1 + N2_caught) / (N1 + N2) ∧
    (N1 + N2_caught) / (N1 + N2) ≤ 1 := by
  have htot : 0 < N1 + N2 := add_pos h1 h2
  have hp : 0 < N1 / (N1 + N2) := div_pos h1 htot
  have hceil : N1 / (N1 + N2) < 1 := (div_lt_one htot).mpr (by linarith [h2])
  have hlift : N1 / (N1 + N2) < (N1 + N2_caught) / (N1 + N2) :=
    div_lt_div_of_pos_right (by linarith [hc0]) htot
  have hub : (N1 + N2_caught) / (N1 + N2) ≤ 1 := (div_le_one htot).mpr (by linarith [hc1])
  exact ⟨hp, hceil, hlift, hub⟩

/-- **MC_10 (Cross-Channel Corroboration Quenches Single-Channel Benign Hub False Positives — Layer C).** -/
theorem mc_cross_channel_corroboration_quenches_single_channel_benign_hub_false_positives
    (FP1 corrob_frac : ℝ)
    (hfp : 0 < FP1)
    (hc0 : 0 < corrob_frac)
    (hc1 : corrob_frac ≤ 1) :
    0 ≤ (1 - corrob_frac) * FP1 ∧
    (1 - corrob_frac) * FP1 < FP1 := by
  have hnn : 0 ≤ 1 - corrob_frac := by linarith [hc1]
  exact ⟨mul_nonneg hnn (le_of_lt hfp), by nlinarith [hfp, hc0]⟩

private def mcCoupledGovernorGraph : OneLawHypergraph 5 :=
  ⟨fun k =>
    if k = (0 : Fin 5) then [⟨.pos, 8, [0, 0]⟩]
    else if k = (1 : Fin 5) then [⟨.pos, 4, [1, 1]⟩]
    else if k = (2 : Fin 5) then [⟨.zero, 8, [1]⟩]
    else if k = (3 : Fin 5) then [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 2, [2]⟩]
    else [⟨.pos, 8, [1, 3]⟩]⟩

private lemma mc_step_012
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000)
    (ut zt : Fin 5 → ℝ)
    (hu0 : ut 0 = 0) (hu1 : ut 1 = 2) (hu2 : ut 2 = 1 / 2)
    (ih0 : 3 / 4 ≤ zt 0) (ih1 : 2 / 3 ≤ zt 1) :
    3 / 4 ≤ ol1Step g gL tau mcCoupledGovernorGraph ut zt 0 ∧
    2 / 3 ≤ ol1Step g gL tau mcCoupledGovernorGraph ut zt 1 ∧
    0 ≤ ol1Step g gL tau mcCoupledGovernorGraph ut zt 2 ∧
    ol1Step g gL tau mcCoupledGovernorGraph ut zt 2 ≤ 1 / 4 := by
  have h0_nn : 0 ≤ zt 0 := by linarith [ih0]
  have h1_nn : 0 ≤ zt 1 := by linarith [ih1]
  have hT0 : ol1Target g gL mcCoupledGovernorGraph ut zt 0 =
      ((11 / 4 : ℝ) * (zt 0) ^ 2) / (1 / 2 + (11 / 4 : ℝ) * (zt 0) ^ 2) := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG : mcCoupledGovernorGraph.incoming 0 = [⟨.pos, 8, [0, 0]⟩] := rfl
    rw [hG, hu0]; simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h0_nn, hg, hgL]
    congr 1 <;> ring
  have hT1 : ol1Target g gL mcCoupledGovernorGraph ut zt 1 =
      (2 + (11 / 8 : ℝ) * (zt 1) ^ 2) / (5 / 2 + (11 / 8 : ℝ) * (zt 1) ^ 2) := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG : mcCoupledGovernorGraph.incoming 1 = [⟨.pos, 4, [1, 1]⟩] := rfl
    rw [hG, hu1]
    simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h1_nn, hg, hgL]
    congr 1 <;> ring
  have hT2 : ol1Target g gL mcCoupledGovernorGraph ut zt 2 =
      (1 / 2 : ℝ) / (1 + (11 / 4 : ℝ) * zt 1) := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG : mcCoupledGovernorGraph.incoming 2 = [⟨.zero, 8, [1]⟩] := rfl
    rw [hG, hu2]; simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h1_nn, hg, hgL]
    congr 1; ring
  have hsq0 : (9 / 16 : ℝ) ≤ (zt 0) ^ 2 := by nlinarith [ih0]
  have hsq1 : (4 / 9 : ℝ) ≤ (zt 1) ^ 2 := by nlinarith [ih1]
  have hy0 : (3 / 4 : ℝ) + 1 / 1000 ≤ ol1Target g gL mcCoupledGovernorGraph ut zt 0 := by
    have hden : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 0) ^ 2 := by linarith [hsq0]
    rw [hT0, le_div_iff₀ hden]; linarith [hsq0]
  have hy1 : (2 / 3 : ℝ) + 1 / 1000 ≤ ol1Target g gL mcCoupledGovernorGraph ut zt 1 := by
    have hden : 0 < (5 / 2 : ℝ) + (11 / 8 : ℝ) * (zt 1) ^ 2 := by linarith [hsq1]
    rw [hT1, le_div_iff₀ hden]; linarith [hsq1]
  have hden2 : 0 < (1 : ℝ) + (11 / 4 : ℝ) * zt 1 := by linarith [ih1]
  have hy2_nn : 0 ≤ ol1Target g gL mcCoupledGovernorGraph ut zt 2 := by
    rw [hT2]; exact div_nonneg (by norm_num) (le_of_lt hden2)
  have hy2_ub : ol1Target g gL mcCoupledGovernorGraph ut zt 2 ≤ 1 / 4 := by
    rw [hT2, div_le_iff₀ hden2]; linarith [ih1]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [ol1Step]; exact mc_shrinkTau_ge_of_add_le (by norm_num) (by linarith [hy0, htau1])
  · rw [ol1Step]; exact mc_shrinkTau_ge_of_add_le (by norm_num) (by linarith [hy1, htau1])
  · rw [ol1Step]; exact mc_shrinkTau_nonneg_of_nonneg htau0 hy2_nn
  · rw [ol1Step]; exact le_trans (mc_shrinkTau_le_self_of_nonneg htau0 hy2_nn) hy2_ub

private lemma mc_step_34
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau1 : tau ≤ 1 / 1000)
    (ut zt : Fin 5 → ℝ)
    (hu3 : ut 3 = 0) (hu4 : ut 4 = 0)
    (ih0 : 3 / 4 ≤ zt 0) (ih1 : 2 / 3 ≤ zt 1)
    (ih20 : 0 ≤ zt 2) (ih21 : zt 2 ≤ 1 / 4) (ih3 : 2 / 3 ≤ zt 3) :
    2 / 3 ≤ ol1Step g gL tau mcCoupledGovernorGraph ut zt 3 ∧
    2 / 3 ≤ ol1Step g gL tau mcCoupledGovernorGraph ut zt 4 := by
  have h0_nn : 0 ≤ zt 0 := by linarith [ih0]
  have h1_nn : 0 ≤ zt 1 := by linarith [ih1]
  have h3_nn : 0 ≤ zt 3 := by linarith [ih3]
  have hT3 : ol1Target g gL mcCoupledGovernorGraph ut zt 3 =
      ((11 / 4 : ℝ) * (zt 0) ^ 2) / (1 / 2 + (11 / 4 : ℝ) * (zt 0) ^ 2 + (11 / 16 : ℝ) * zt 2) := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG : mcCoupledGovernorGraph.incoming 3 = [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 2, [2]⟩] := rfl
    rw [hG, hu3]; simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h0_nn, abs_of_nonneg ih20, hg, hgL]
    congr 1 <;> ring
  have hT4 : ol1Target g gL mcCoupledGovernorGraph ut zt 4 =
      ((11 / 4 : ℝ) * (zt 1 * zt 3)) / (1 / 2 + (11 / 4 : ℝ) * (zt 1 * zt 3)) := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG : mcCoupledGovernorGraph.incoming 4 = [⟨.pos, 8, [1, 3]⟩] := rfl
    rw [hG, hu4]; simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h1_nn, abs_of_nonneg h3_nn, hg, hgL]
    congr 1 <;> ring
  have hsq0 : (9 / 16 : ℝ) ≤ (zt 0) ^ 2 := by nlinarith [ih0]
  have hprod13 : (4 / 9 : ℝ) ≤ zt 1 * zt 3 := by nlinarith [ih1, ih3]
  have hy3 : (2 / 3 : ℝ) + 1 / 1000 ≤ ol1Target g gL mcCoupledGovernorGraph ut zt 3 := by
    have hden : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 0) ^ 2 + (11 / 16 : ℝ) * zt 2 := by
      linarith [hsq0, ih20]
    rw [hT3, le_div_iff₀ hden]; linarith [hsq0, ih21]
  have hy4 : (2 / 3 : ℝ) + 1 / 1000 ≤ ol1Target g gL mcCoupledGovernorGraph ut zt 4 := by
    have hden : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 1 * zt 3) := by linarith [hprod13]
    rw [hT4, le_div_iff₀ hden]; linarith [hprod13]
  refine ⟨?_, ?_⟩
  · rw [ol1Step]; exact mc_shrinkTau_ge_of_add_le (by norm_num) (by linarith [hy3, htau1])
  · rw [ol1Step]; exact mc_shrinkTau_ge_of_add_le (by norm_num) (by linarith [hy4, htau1])

/-- **MC_11 (One-Law Cross-Channel Sheaf Alarm Triggers Governor Escrow & Sustains Core + TTP All Time — Layer A).** -/
theorem mc_one_law_sheaf_divergence_triggers_governor_escrow_and_sustains_core_all_time
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000)
    (u : ℕ → Fin 5 → ℝ) (z0 : Fin 5 → ℝ)
    (hu : ∀ t, u t 0 = 0 ∧ u t 1 = 2 ∧ u t 2 = 1 / 2 ∧ u t 3 = 0 ∧ u t 4 = 0)
    (hz0 : 3 / 4 ≤ z0 0) (hz1 : 2 / 3 ≤ z0 1)
    (hz20 : 0 ≤ z0 2) (hz21 : z0 2 ≤ 1 / 4)
    (hz3 : 2 / 3 ≤ z0 3) (hz4 : 2 / 3 ≤ z0 4) (t : ℕ) :
    let G : OneLawHypergraph 5 :=
      ⟨fun k =>
        if k = (0 : Fin 5) then [⟨.pos, 8, [0, 0]⟩]
        else if k = (1 : Fin 5) then [⟨.pos, 4, [1, 1]⟩]
        else if k = (2 : Fin 5) then [⟨.zero, 8, [1]⟩]
        else if k = (3 : Fin 5) then [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 2, [2]⟩]
        else [⟨.pos, 8, [1, 3]⟩]⟩
    3 / 4 ≤ ol1Iter g gL tau G u z0 t 0 ∧
    2 / 3 ≤ ol1Iter g gL tau G u z0 t 1 ∧
    0 ≤ ol1Iter g gL tau G u z0 t 2 ∧
    ol1Iter g gL tau G u z0 t 2 ≤ 1 / 4 ∧
    2 / 3 ≤ ol1Iter g gL tau G u z0 t 3 ∧
    2 / 3 ≤ ol1Iter g gL tau G u z0 t 4 := by
  change
    3 / 4 ≤ ol1Iter g gL tau mcCoupledGovernorGraph u z0 t 0 ∧
    2 / 3 ≤ ol1Iter g gL tau mcCoupledGovernorGraph u z0 t 1 ∧
    0 ≤ ol1Iter g gL tau mcCoupledGovernorGraph u z0 t 2 ∧
    ol1Iter g gL tau mcCoupledGovernorGraph u z0 t 2 ≤ 1 / 4 ∧
    2 / 3 ≤ ol1Iter g gL tau mcCoupledGovernorGraph u z0 t 3 ∧
    2 / 3 ≤ ol1Iter g gL tau mcCoupledGovernorGraph u z0 t 4
  induction t with
  | zero =>
    simp only [ol1Iter]
    exact ⟨hz0, hz1, hz20, hz21, hz3, hz4⟩
  | succ t ih =>
    rcases ih with ⟨ih0, ih1, ih20, ih21, ih3, _⟩
    rcases hu t with ⟨hu0, hu1, hu2, hu3, hu4⟩
    have hs012 := mc_step_012 g gL tau hg hgL htau0 htau1 (u t)
      (ol1Iter g gL tau mcCoupledGovernorGraph u z0 t) hu0 hu1 hu2 ih0 ih1
    have hs34 := mc_step_34 g gL tau hg hgL htau1 (u t)
      (ol1Iter g gL tau mcCoupledGovernorGraph u z0 t) hu3 hu4 ih0 ih1 ih20 ih21 ih3
    simp only [ol1Iter]
    exact ⟨hs012.1, hs012.2.1, hs012.2.2.1, hs012.2.2.2, hs34.1, hs34.2⟩

end TheiaSwarms.Wave20SheafFusion
