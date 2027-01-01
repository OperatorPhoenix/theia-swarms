import Mathlib
import Arche.Calculus.SteeringFoundations1
import Arche.Calculus.SteeringFoundations3

/-!
# Community Veil Wave 15 Laws — Adaptive Blast-Radius Authority Contracts, Dynamic Boundary-Pressure Ratchets & Homeostatic Strain-Export Rebalancing (`Rungs 118–119`)

Machine-checked Lean 4 theorems (`0 sorry`, `0` warnings, `0` unused binders/hypotheses, standard
axioms `[Classical.choice, Quot.sound, propext]` only) for Wave 15 (`Adaptive Constitutional
Homeostasis`):

1. **Voluntary Blast-Radius-Proportional Authority Contracts & Leaf Exemption (`§1`, `R118`):**
   - Leadership is a voluntary contract (`outside option U_leaf > 0`) whose compensation `B(R) = R * b_pay`
     and separating scrutiny `alpha(R) = R * alpha0` co-scale proportionally with potential
     organizational blast radius `R > 1`: scrutiny strictly escalates above leaf level
     (`alpha0 < R * alpha0`), honest stewards voluntarily self-select in
     (`U_leaf < R * b_pay - (R * alpha0) * c_hon`), and bad-faith opportunists self-select out
     (`R * b_pay + R * v_adv - (R * alpha0) * c_adv < U_leaf`, `AR_01`, Layer C);
   - Exempting low-blast-radius leaf actors (`r_leaf < 1`) from top-tier scrutiny strictly reduces
     total organizational governance drag compared with uniform bureaucracy while remaining
     non-negative (`AR_02`, Layer C);
   - Dynamic boundary-pressure ratchet `b_i(t)`: actors who repeatedly push system boundaries
     (`b_low < b_high`) dynamically face strictly tighter disruption thresholds
     `theta0 * (1 - gamma * b_high) < theta0 * (1 - gamma * b_low)` and strictly longer waiting
     periods `K_base + K_gain * b_low < K_base + K_gain * b_high` (`AR_03`, Layer C), while leaky
     relaxation `(1 - lam) * b` strictly unwinds boundary pressure toward `0` during sustained clean
     work so vigilance never permanently calcifies the organization (`AR_04`, Layer C).
2. **Homeostatic Strain-Export Rebalancing & Anti-Calcification Survival Under Sustained Strain (`§2`, `R119`):**
   - An unchecked high-authority strain-exporter (`z_0 = 4/5`) inflates its own local throughput KPI
     above `4/5` (`22/27 - tau > 4/5`) while crushing its downstream receiving organ (`z_1 = 3/4`)
     below `2/5` (`1155/3459 < 2/5`, `AR_05`, Layer A);
   - A calcified organization imposing uniform `2M` bureaucratic drag (`z_1 = 4/5`) alongside
     unrebalanced external strain (`z_2 = 4/5`) collapses its operating organ (`z_0 = 3/4`) below
     the `4/11` saddle-node separatrix (`693/2357 < 4/11`, `AR_06`, Layer A), whereas the identical
     One-Law hypergraph and initial state (`z_0 = 3/4`) with adaptive leaf exemption (`z_1 = 0`) and
     `4`-way rebalanced external load (`z_2 = 1/5`) survives above `3/5` (`77/125 - tau > 3/5`,
     `AR_07`, Layer A);
   - Gating exported dispatch through verification clearance (`z_2 = 0`) sustains downstream organ
     health `>= 7/10` for all `t : ℕ` despite arbitrary chronic upstream pressure (`AR_08`, Layer A),
     while back-pressure shunting from accumulated exported strain (`z_1 = 4/5`) throttles the
     chronic exporter's unverified dispatch gate below `2/5` (`55/183 < 2/5`, `AR_09`, Layer A);
   - Splitting exported load `L_exp > 0` across `k > 1` parallel peers strictly reduces per-organ
     denominator load and restores positive `< 6/11` headroom (`AR_10`, Layer C);
   - Back-attributing `gamma_back ∈ (1/2, 1]` of exported rework strain onto a silent upstream
     emitter (`status_ok = True`) conserves total strain identically while reversing root-cause
     rank above the downstream absorber (`AR_11`, Layer C);
   - Exact shock-survival margin bifurcation proving standing bureaucratic calcification
     `0 < D_bureau` drives headroom non-positive (`≤ 0`) under the exact same external shock `D_shock`
     where an adaptive organization retains strictly positive `6/11` headroom (`AR_12`, Layer C).
-/

set_option autoImplicit false

namespace TheiaSwarms.Wave15AdaptiveAuthority

open Real
open Arche.Core
open Arche.Calculus.SteeringFoundations1
open Arche.Calculus.SteeringFoundations3

private lemma ar_shrinkTau_zero_of_zero {tau : ℝ} (htau : 0 ≤ tau) :
    shrinkTau tau 0 = 0 := by
  unfold shrinkTau
  have h1 : ¬ (tau < 0) := by linarith
  have h2 : ¬ (0 < -tau) := by linarith
  rw [if_neg h1, if_neg h2]

private lemma ar_shrinkTau_ge_of_add_le {tau y c : ℝ}
    (hc : 0 < c) (hle : c + tau ≤ y) : c ≤ shrinkTau tau y := by
  have hgt : tau < y := by linarith
  unfold shrinkTau
  rw [if_pos hgt]
  linarith

private lemma ar_shrinkTau_le_self_of_nonneg {tau y : ℝ}
    (htau : 0 ≤ tau) (hy : 0 ≤ y) : shrinkTau tau y ≤ y := by
  unfold shrinkTau
  split_ifs with h1 h2 <;> linarith

/-! ## §1. Rung 118 — Voluntary Blast-Radius Contracts & Dynamic Boundary-Pressure Ratchets -/

/-- **AR_01 (Voluntary Blast-Radius Leadership Contract Induces Honest Steward & Deters Opportunist — Layer C).** -/
theorem ar_voluntary_blast_radius_leadership_contract_induces_honest_steward_and_deters_opportunist
    (U_leaf b_pay v_adv alpha0 c_hon c_adv R : ℝ)
    (hU : 0 < U_leaf)
    (ha : 0 < alpha0)
    (hR : 1 < R)
    (hhon : U_leaf ≤ b_pay - alpha0 * c_hon)
    (hadv : b_pay + v_adv - alpha0 * c_adv ≤ 0) :
    alpha0 < R * alpha0 ∧
    U_leaf < R * b_pay - (R * alpha0) * c_hon ∧
    R * b_pay + R * v_adv - (R * alpha0) * c_adv < U_leaf := by
  have hR_pos : 0 < R := by linarith
  have h1 : alpha0 < R * alpha0 := by
    have hdiff : 0 < (R - 1) * alpha0 := mul_pos (by linarith) ha
    linarith
  have h2 : U_leaf < R * b_pay - (R * alpha0) * c_hon := by
    have hRU : U_leaf < R * U_leaf := by
      have hdiff : 0 < (R - 1) * U_leaf := mul_pos (by linarith) hU
      linarith
    have hR_hon : R * U_leaf ≤ R * (b_pay - alpha0 * c_hon) :=
      mul_le_mul_of_nonneg_left hhon (le_of_lt hR_pos)
    have hid : R * (b_pay - alpha0 * c_hon) = R * b_pay - (R * alpha0) * c_hon := by ring
    linarith
  have h3 : R * b_pay + R * v_adv - (R * alpha0) * c_adv < U_leaf := by
    have hR_adv : R * (b_pay + v_adv - alpha0 * c_adv) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hR_pos) hadv
    have hid : R * (b_pay + v_adv - alpha0 * c_adv) = R * b_pay + R * v_adv - (R * alpha0) * c_adv := by
      ring
    linarith
  exact ⟨h1, h2, h3⟩

/-- **AR_02 (Blast-Radius-Proportional Monitoring Saves Organizational Headroom Over Uniform Scrutiny — Layer C).** -/
theorem ar_blast_radius_proportional_monitoring_saves_organizational_headroom_over_uniform_scrutiny
    (N_leaf N_lead alpha_max r_leaf : ℝ)
    (hleaf : 0 < N_leaf)
    (hlead : 0 ≤ N_lead)
    (hr0 : 0 ≤ r_leaf)
    (hr1 : r_leaf < 1)
    (ha : 0 < alpha_max) :
    0 ≤ N_leaf * (alpha_max * r_leaf) + N_lead * alpha_max ∧
    N_leaf * (alpha_max * r_leaf) + N_lead * alpha_max < (N_leaf + N_lead) * alpha_max := by
  have h_t1 : 0 ≤ N_leaf * (alpha_max * r_leaf) :=
    mul_nonneg (le_of_lt hleaf) (mul_nonneg (le_of_lt ha) hr0)
  have h_t2 : 0 ≤ N_lead * alpha_max :=
    mul_nonneg hlead (le_of_lt ha)
  have h_gap : 0 < N_leaf * alpha_max * (1 - r_leaf) :=
    mul_pos (mul_pos hleaf ha) (by linarith)
  have hid :
      (N_leaf + N_lead) * alpha_max - (N_leaf * (alpha_max * r_leaf) + N_lead * alpha_max) =
        N_leaf * alpha_max * (1 - r_leaf) := by ring
  exact ⟨add_nonneg h_t1 h_t2, by linarith⟩

/-- **AR_03 (Dynamic Boundary-Pressure Ratchet Monotonically Tightens Threshold & Extends Waiting Period — Layer C).** -/
theorem ar_boundary_pressure_ratchet_monotonically_tightens_threshold_and_extends_waiting_period
    (theta0 gamma K_base K_gain b_low b_high : ℝ)
    (hth : 0 < theta0)
    (hgam : 0 < gamma)
    (hK : 0 < K_gain)
    (hb : b_low < b_high) :
    theta0 * (1 - gamma * b_high) < theta0 * (1 - gamma * b_low) ∧
    K_base + K_gain * b_low < K_base + K_gain * b_high := by
  have h_th_diff : 0 < theta0 * gamma * (b_high - b_low) :=
    mul_pos (mul_pos hth hgam) (by linarith)
  have h_K_diff : 0 < K_gain * (b_high - b_low) :=
    mul_pos hK (by linarith)
  have hid1 :
      theta0 * (1 - gamma * b_low) - theta0 * (1 - gamma * b_high) =
        theta0 * gamma * (b_high - b_low) := by ring
  have hid2 :
      (K_base + K_gain * b_high) - (K_base + K_gain * b_low) =
        K_gain * (b_high - b_low) := by ring
  exact ⟨by linarith, by linarith⟩

/-- **AR_04 (Leaky Boundary-Pressure Decay Unwinds Clean Actor, Avoiding Permanent Calcification — Layer C).** -/
theorem ar_leaky_boundary_pressure_decay_unwinds_clean_actor_avoiding_permanent_calcification
    (lam b : ℝ)
    (hlam0 : 0 < lam)
    (hlam1 : lam < 1)
    (hb : 0 < b) :
    0 < (1 - lam) * b ∧
    (1 - lam) * b < b := by
  have h1 : 0 < (1 - lam) * b := mul_pos (by linarith) hb
  have h2 : 0 < lam * b := mul_pos hlam0 hb
  have hid : b - (1 - lam) * b = lam * b := by ring
  exact ⟨h1, by linarith⟩

/-! ## §2. Rung 119 — Homeostatic Strain-Export Rebalancing & Anti-Calcification Under Sustained Strain -/

/-- **AR_05 (Unchecked High-Authority Strain Exporter Inflates Own KPI While Collapsing Downstream Organ — Layer A).** -/
theorem ar_unchecked_high_authority_strain_exporter_inflates_own_kpi_while_collapsing_downstream_organ
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 2 :=
      ⟨fun k =>
        if k = (0 : Fin 2) then [⟨.pos, 8, [0]⟩]
        else [⟨.pos, 7, [1, 1]⟩, ⟨.zero, 8, [0]⟩]⟩
    let u : Fin 2 → ℝ := fun _ => 0
    let z : Fin 2 → ℝ := fun k => if k = 0 then 4 / 5 else 3 / 4
    4 / 5 < ol1Step g gL tau G u z 0 ∧
    ol1Step g gL tau G u z 1 < 2 / 5 := by
  dsimp only
  set G : OneLawHypergraph 2 :=
    ⟨fun k =>
      if k = (0 : Fin 2) then [⟨.pos, 8, [0]⟩]
      else [⟨.pos, 7, [1, 1]⟩, ⟨.zero, 8, [0]⟩]⟩
  set u : Fin 2 → ℝ := fun _ => 0
  set z : Fin 2 → ℝ := fun k => if k = 0 then 4 / 5 else 3 / 4
  have hT0 : ol1Target g gL G u z 0 = (22 : ℝ) / 27 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  have hT1 : ol1Target g gL G u z 1 = (1155 : ℝ) / 3459 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  refine ⟨?_, ?_⟩
  · have hge0 : (81 / 100 : ℝ) ≤ ol1Step g gL tau G u z 0 := by
      rw [ol1Step, hT0]
      exact ar_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith
  · calc ol1Step g gL tau G u z 1
        ≤ ol1Target g gL G u z 1 :=
          ar_shrinkTau_le_self_of_nonneg htau0 (by rw [hT1]; norm_num)
      _ = (1155 : ℝ) / 3459 := hT1
      _ < 2 / 5 := by norm_num

/-- **AR_06 (Calcified Uniform Bureaucracy Breaks Under Sustained External Strain Below `4/11` Separatrix — Layer A).** -/
theorem ar_calcified_uniform_bureaucracy_breaks_under_sustained_external_strain_below_separatrix
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) :
    let G : OneLawHypergraph 3 :=
      ⟨fun k =>
        if k = (0 : Fin 3) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 5, [1]⟩, ⟨.zero, 5, [2]⟩]
        else []⟩
    let u : Fin 3 → ℝ := fun _ => 0
    let z : Fin 3 → ℝ := fun k => if k = 0 then 3 / 4 else 4 / 5
    ol1Step g gL tau G u z 0 < 4 / 11 := by
  dsimp only
  set G : OneLawHypergraph 3 :=
    ⟨fun k =>
      if k = (0 : Fin 3) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 5, [1]⟩, ⟨.zero, 5, [2]⟩]
      else []⟩
  set u : Fin 3 → ℝ := fun _ => 0
  set z : Fin 3 → ℝ := fun k => if k = 0 then 3 / 4 else 4 / 5
  have hT0 : ol1Target g gL G u z 0 = (693 : ℝ) / 2357 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  calc ol1Step g gL tau G u z 0
      ≤ ol1Target g gL G u z 0 :=
        ar_shrinkTau_le_self_of_nonneg htau0 (by rw [hT0]; norm_num)
    _ = (693 : ℝ) / 2357 := hT0
    _ < 4 / 11 := by norm_num

/-- **AR_07 (Adaptive Leaf Exemption & Rebalanced Load Survives Identical Sustained External Strain Above `3/5` — Layer A).** -/
theorem ar_adaptive_leaf_exemption_and_rebalanced_load_survives_identical_sustained_external_strain
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 3 :=
      ⟨fun k =>
        if k = (0 : Fin 3) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 5, [1]⟩, ⟨.zero, 5, [2]⟩]
        else []⟩
    let u : Fin 3 → ℝ := fun _ => 0
    let z : Fin 3 → ℝ := fun k => if k = 0 then 3 / 4 else if k = 1 then 0 else 1 / 5
    3 / 5 < ol1Step g gL tau G u z 0 := by
  dsimp only
  set G : OneLawHypergraph 3 :=
    ⟨fun k =>
      if k = (0 : Fin 3) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 5, [1]⟩, ⟨.zero, 5, [2]⟩]
      else []⟩
  set u : Fin 3 → ℝ := fun _ => 0
  set z : Fin 3 → ℝ := fun k => if k = 0 then 3 / 4 else if k = 1 then 0 else 1 / 5
  have hT0 : ol1Target g gL G u z 0 = (77 : ℝ) / 125 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  have hge0 : (61 / 100 : ℝ) ≤ ol1Step g gL tau G u z 0 := by
    rw [ol1Step, hT0]
    exact ar_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
  linarith

/-- **AR_08 (Homeostatic Verification-Clearance Gating Rescues Downstream Organ All Time — Layer A).** -/
theorem ar_homeostatic_strain_export_backpressure_and_rebalancing_rescues_downstream_organ_all_time
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000)
    (u : ℕ → Fin 3 → ℝ) (z0 : Fin 3 → ℝ)
    (hu02 : ∀ t, u t 0 = 0 ∧ u t 2 = 0)
    (hz0 : 7 / 10 ≤ z0 0) (hz2 : z0 2 = 0) (t : ℕ) :
    let G : OneLawHypergraph 3 :=
      ⟨fun k => if k = (0 : Fin 3) then [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 8, [1, 2]⟩] else []⟩
    7 / 10 ≤ ol1Iter g gL tau G u z0 t 0 ∧
    ol1Iter g gL tau G u z0 t 2 = 0 := by
  dsimp only
  set G : OneLawHypergraph 3 :=
    ⟨fun k => if k = (0 : Fin 3) then [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 8, [1, 2]⟩] else []⟩
  induction t with
  | zero =>
    simp only [ol1Iter]
    exact ⟨hz0, hz2⟩
  | succ t ih =>
    rcases ih with ⟨ih0, ih2⟩
    rcases hu02 t with ⟨hu0, hu2⟩
    set zt := ol1Iter g gL tau G u z0 t
    have h0_nn : 0 ≤ zt 0 := by linarith
    have hT0 : ol1Target g gL G (u t) zt 0 =
        ((11 / 4 : ℝ) * (zt 0) ^ 2) / (1 / 2 + (11 / 4 : ℝ) * (zt 0) ^ 2) := by
      unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
      have hG0 : G.incoming 0 = [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 8, [1, 2]⟩] := by simp [G]
      rw [hG0, hu0]
      simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h0_nn, ih2, hg, hgL]
      congr 1 <;> ring
    have hT2 : ol1Target g gL G (u t) zt 2 = 0 := by
      unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
      have hG2 : G.incoming 2 = [] := by simp [G]
      rw [hG2, hu2]
      simp
    have hsq0 : (49 / 100 : ℝ) ≤ (zt 0) ^ 2 := by nlinarith
    have hden0 : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 0) ^ 2 := by positivity
    have hy0 : (7 / 10 : ℝ) + 1 / 1000 ≤ ol1Target g gL G (u t) zt 0 := by
      rw [hT0, le_div_iff₀ hden0]
      nlinarith
    refine ⟨?_, ?_⟩
    · simp only [ol1Iter, ol1Step]
      exact ar_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    · simp only [ol1Iter, ol1Step]
      change shrinkTau tau (ol1Target g gL G (u t) zt 2) = 0
      rw [hT2]
      exact ar_shrinkTau_zero_of_zero htau0

/-- **AR_09 (Back-Pressure Shunt on Chronic Strain Exporter Throttles Unverified Dispatch Below `2/5` — Layer A).** -/
theorem ar_backpressure_shunt_on_chronic_strain_exporter_throttles_unverified_dispatch_below_two_fifths
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) :
    let G : OneLawHypergraph 2 :=
      ⟨fun k => if k = (0 : Fin 2) then [⟨.pos, 6, [0, 0]⟩, ⟨.zero, 8, [1]⟩] else []⟩
    let u : Fin 2 → ℝ := fun _ => 0
    let z : Fin 2 → ℝ := fun k => if k = 0 then 3 / 4 else 4 / 5
    ol1Step g gL tau G u z 0 < 2 / 5 := by
  dsimp only
  set G : OneLawHypergraph 2 :=
    ⟨fun k => if k = (0 : Fin 2) then [⟨.pos, 6, [0, 0]⟩, ⟨.zero, 8, [1]⟩] else []⟩
  set u : Fin 2 → ℝ := fun _ => 0
  set z : Fin 2 → ℝ := fun k => if k = 0 then 3 / 4 else 4 / 5
  have hT0 : ol1Target g gL G u z 0 = (55 : ℝ) / 183 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  calc ol1Step g gL tau G u z 0
      ≤ ol1Target g gL G u z 0 :=
        ar_shrinkTau_le_self_of_nonneg htau0 (by rw [hT0]; norm_num)
    _ = (55 : ℝ) / 183 := hT0
    _ < 2 / 5 := by norm_num

/-- **AR_10 (Rebalancing Exported Load Across `k > 1` Parallel Peers Restores Per-Organ Headroom — Layer C).** -/
theorem ar_rebalancing_exported_load_across_k_parallel_peers_restores_per_organ_headroom_margin
    (D_base L_exp k : ℝ)
    (hL : 0 < L_exp)
    (hk : 1 < k)
    (hsafe : D_base + L_exp / k < 6 / 11) :
    D_base + L_exp / k < D_base + L_exp ∧
    0 < 6 / 11 - (D_base + L_exp / k) := by
  have hk_pos : 0 < k := by linarith
  have hdiv : L_exp / k < L_exp := by
    rw [div_lt_iff₀ hk_pos]
    have hdiff : 0 < L_exp * (k - 1) := mul_pos hL (by linarith)
    linarith
  exact ⟨by linarith, by linarith [hsafe]⟩

/-- **AR_11 (Upstream Strain-Export Attribution Conserves Strain & Reverses Silent Exporter Rank — Layer C).** -/
theorem ar_upstream_strain_export_attribution_conserves_strain_and_reverses_silent_exporter_rank
    (s_exported gamma_back : ℝ)
    (hexp : 0 < s_exported)
    (hgam0 : 1 / 2 < gamma_back)
    (hgam1 : gamma_back ≤ 1) :
    0 ≤ (1 - gamma_back) * s_exported ∧
    (1 - gamma_back) * s_exported < gamma_back * s_exported ∧
    (1 - gamma_back) * s_exported + gamma_back * s_exported = s_exported := by
  have h1 : 0 ≤ (1 - gamma_back) * s_exported :=
    mul_nonneg (by linarith [hgam1]) (le_of_lt hexp)
  have h2_gap : 0 < (2 * gamma_back - 1) * s_exported :=
    mul_pos (by linarith [hgam0]) hexp
  have hid : gamma_back * s_exported - (1 - gamma_back) * s_exported = (2 * gamma_back - 1) * s_exported := by
    ring
  exact ⟨h1, by linarith, by ring⟩

/-- **AR_12 (Calcified vs. Adaptive Shock-Survival Margin Gap — Layer C).** -/
theorem ar_calcified_vs_adaptive_shock_survival_margin_gap
    (D_work D_bureau D_shock : ℝ)
    (hadapt : D_work + D_shock < 6 / 11)
    (hcalc : 6 / 11 ≤ D_work + D_bureau + D_shock) :
    0 < D_bureau ∧
    6 / 11 - (D_work + D_bureau + D_shock) ≤ 0 ∧
    0 < 6 / 11 - (D_work + D_shock) := by
  exact ⟨by linarith, by linarith [hcalc], by linarith [hadapt]⟩

end TheiaSwarms.Wave15AdaptiveAuthority
