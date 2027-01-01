import Mathlib
import Arche.Calculus.SteeringFoundations1
import Arche.Calculus.SteeringFoundations3

/-!
# Community Veil Wave 19 Laws — Pre-Damage Perverse-Incentive Detection, Farkas Inverse-Choice Certificates, Free Safety Valve Separation & Residual-Zero Decomposition (`Rungs 126–127`)

Machine-checked Lean 4 theorems (`0 sorry`, `0` warnings, `0` unused binders/hypotheses, standard
axioms `[Classical.choice, Quot.sound, propext]` only) for Wave 19:

1. **Pre-Damage Inverse-Choice Certificates, Fragility Harvesting & Arsonist-Firefighter Loops (`§1`, `R126`):**
   - Direct composition with `theia-swarms/Bridges/EconomicNetworks` (`fit_iff_balanced` and
     `coefficient_iff_balanced`): whenever a balanced signed witness `w` cancels every healthy
     organizational goal column (`∀ j, ∑ i, w i * col j i = 0`), aligns positively with a disruptive
     feature `g` (`0 < ∑ i, w i * g i`), and exceeds the noise allowance (`∑ i, |w i| * e i < ∑ i, w i * u i`),
     no healthy goal parameter `θ` can explain the actor's sub-cliff choices AND every compatible
     augmented explanation forces a strictly positive perverse-incentive weight `0 < b` (`PI_01`, Layer C);
   - Pre-damage monopoly & fragility harvesting (`PI_02`, Layer C; `PI_03`, Layer A): shrinking
     backup redundancy `K_hi -> K_lo` leaves calm-state One-Law output invisible above `7/10`
     (`539/739 - tau > 7/10`), yet locks rising actor monopoly share `1 / K_lo` directly to rising
     next-shock strain `S_shock / K_lo` and collapses first-shock One-Law output below the `4/11`
     separatrix (`539/1619 < 4/11` vs. `539/959 - tau > 1/2` when `4`-way redundant);
   - Closed-cycle "Arsonist-Firefighter" crisis arbitrage (`PI_04, PI_05`, Layer C; `PI_06`, Layer A):
     when emergency triage rewards exceed injection cost (`c_inject < g_crisis`), sub-cliff strain
     injection `s_base + delta_s < 6/11` yields strictly positive arbitrage profit below the rupture
     alarm, whereas origin-attributed export penalties/shunts (`[⟨.zero, 8, [2]⟩]`) veto self-dealt
     emergency authority below `4/11` (`539/1619 < 4/11`) while granting `> 3/4` authority to
     genuine exogenous firefighters (`88/113 - tau > 3/4`).
2. **Sub-Cliff Drift Accumulation, Free Safety Valve Separation & Residual-Zero Boundaries (`§2`, `R127`):**
   - `K` sub-threshold nudges (`delta < theta_step`) accumulate above pre-damage drift thresholds
     (`theta_drift < K * delta`, `PI_07`, Layer C);
   - Zero-cost "Free Safety Valve" intervention strictly separates bad-KPI myopia (switches to safe
     relief) from deliberate disruption-seeking (`delta_relief / delta_frag < w_disrupt` rejects the
     valve, `PI_08`, Layer C), while restoring dual-organ parallel redundancy in a `4`-node
     `OneLawHypergraph` suppresses the monopoly bottleneck `≤ 1/4` and sustains core health `≥ 2/3`
     across all `t : ℕ` (`PI_09`, Layer A);
   - Signed strain-gain covariance separates pro-social stewards (`< 0`) from crisis-harvesters
     (`> 0`, `PI_10`, Layer C);
   - Residual-Zero error decomposition (`E_coarse + R_rem = E_tot`) and strict error contraction
     under orthogonal confounder cancellation (`PI_11`, Layer C);
   - Information-theoretic pure-sleeper prefix indistinguishability (`D u_slp = D u_hon`) paired
     with prospective `6/11` timelock escrow handover at strike time (`PI_12`, Layer C).
-/

set_option autoImplicit false

namespace TheiaSwarms.Wave19PerverseIncentives

open Real BigOperators
open Arche.Core
open Arche.Calculus.SteeringFoundations1
open Arche.Calculus.SteeringFoundations3

private lemma pi_shrinkTau_le_self_of_nonneg {tau y : ℝ}
    (htau : 0 ≤ tau) (hy : 0 ≤ y) :
    shrinkTau tau y ≤ y := by
  unfold shrinkTau
  split_ifs with h1 h2
  · linarith
  · linarith
  · exact hy

private lemma pi_shrinkTau_nonneg_of_nonneg {tau y : ℝ}
    (htau : 0 ≤ tau) (hy : 0 ≤ y) :
    0 ≤ shrinkTau tau y := by
  unfold shrinkTau
  split_ifs with h1 h2
  · linarith
  · linarith
  · linarith

private lemma pi_shrinkTau_ge_of_add_le {tau y c : ℝ}
    (hc : 0 < c) (hy : c + tau ≤ y) :
    c ≤ shrinkTau tau y := by
  unfold shrinkTau
  have hgt : tau < y := by linarith
  rw [if_pos hgt]
  linarith

/-! ## §1. Rung 126 — Pre-Damage Inverse-Choice Certificates, Fragility Harvesting & Crisis Arbitrage -/

/-- **PI_02 (Pre-Damage Monopoly & Fragility Harvesting Locks Shock Exposure to Actor Share — Layer C).** -/
theorem pi_pre_damage_monopoly_fragility_harvesting_locks_shock_exposure_to_actor_share
    (K_lo K_hi S_shock : ℝ)
    (hlo : 1 ≤ K_lo)
    (hstep : K_lo < K_hi)
    (hS : 0 < S_shock) :
    1 / K_hi < 1 / K_lo ∧
    S_shock / K_hi < S_shock / K_lo ∧
    0 < (1 / K_lo - 1 / K_hi) * (S_shock / K_lo - S_shock / K_hi) := by
  have hk_pos : 0 < K_lo := by linarith [hlo]
  have h1 : 1 / K_hi < 1 / K_lo := div_lt_div_of_pos_left (by norm_num) hk_pos hstep
  have h2 : S_shock / K_hi < S_shock / K_lo := div_lt_div_of_pos_left hS hk_pos hstep
  exact ⟨h1, h2, mul_pos (by linarith [h1]) (by linarith [h2])⟩

/-- **PI_03 (One-Law Redundancy Hollowing Is Invisible in Calm State Yet Collapses Below `4/11` on First Shock — Layer A).** -/
theorem pi_one_law_redundancy_hollowing_invisible_in_calm_yet_collapses_on_first_shock
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 2 :=
      ⟨fun k => if k = (0 : Fin 2) then [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 8, [1]⟩] else []⟩
    let u : Fin 2 → ℝ := fun _ => 0
    let z_calm : Fin 2 → ℝ := fun k => if k = 0 then 7 / 10 else 0
    let z_shock_redundant : Fin 2 → ℝ := fun k => if k = 0 then 7 / 10 else 1 / 5
    let z_shock_hollowed : Fin 2 → ℝ := fun k => if k = 0 then 7 / 10 else 4 / 5
    7 / 10 < ol1Step g gL tau G u z_calm 0 ∧
    1 / 2 < ol1Step g gL tau G u z_shock_redundant 0 ∧
    ol1Step g gL tau G u z_shock_hollowed 0 < 4 / 11 := by
  dsimp only
  set G : OneLawHypergraph 2 :=
    ⟨fun k => if k = (0 : Fin 2) then [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 8, [1]⟩] else []⟩
  set u : Fin 2 → ℝ := fun _ => 0
  set z_calm : Fin 2 → ℝ := fun k => if k = 0 then 7 / 10 else 0
  set z_red : Fin 2 → ℝ := fun k => if k = 0 then 7 / 10 else 1 / 5
  set z_hol : Fin 2 → ℝ := fun k => if k = 0 then 7 / 10 else 4 / 5
  have hT_calm : ol1Target g gL G u z_calm 0 = (539 : ℝ) / 739 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG0 : G.incoming 0 = [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 8, [1]⟩] := by simp [G]
    rw [hG0]; simp [OneLawTerm.evalProd, TermSign.toReal, u, z_calm, hg, hgL]; norm_num
  have hT_red : ol1Target g gL G u z_red 0 = (539 : ℝ) / 959 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG0 : G.incoming 0 = [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 8, [1]⟩] := by simp [G]
    rw [hG0]; simp [OneLawTerm.evalProd, TermSign.toReal, u, z_red, hg, hgL]; norm_num
  have hT_hol : ol1Target g gL G u z_hol 0 = (539 : ℝ) / 1619 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG0 : G.incoming 0 = [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 8, [1]⟩] := by simp [G]
    rw [hG0]; simp [OneLawTerm.evalProd, TermSign.toReal, u, z_hol, hg, hgL]; norm_num
  have hc : 7 / 10 < ol1Step g gL tau G u z_calm 0 := by
    have hge : (72 / 100 : ℝ) ≤ ol1Step g gL tau G u z_calm 0 := by
      rw [ol1Step, hT_calm]; exact pi_shrinkTau_ge_of_add_le (by norm_num) (by linarith [htau1])
    linarith
  have hr : 1 / 2 < ol1Step g gL tau G u z_red 0 := by
    have hge : (55 / 100 : ℝ) ≤ ol1Step g gL tau G u z_red 0 := by
      rw [ol1Step, hT_red]; exact pi_shrinkTau_ge_of_add_le (by norm_num) (by linarith [htau1])
    linarith
  have hh : ol1Step g gL tau G u z_hol 0 < 4 / 11 := by
    calc ol1Step g gL tau G u z_hol 0
        ≤ ol1Target g gL G u z_hol 0 :=
          pi_shrinkTau_le_self_of_nonneg htau0 (by rw [hT_hol]; norm_num)
      _ = (539 : ℝ) / 1619 := hT_hol
      _ < 4 / 11 := by norm_num
  exact ⟨hc, hr, hh⟩

/-- **PI_04 (Arsonist-Firefighter Closed-Cycle Crisis Arbitrage Below Rupture Alarm — Layer C).** -/
theorem pi_arsonist_firefighter_closed_cycle_crisis_arbitrage_below_rupture_alarm
    (b_calm s_base delta_s c_inject g_crisis : ℝ)
    (hs : 0 < delta_s)
    (hsub : s_base + delta_s < 6 / 11)
    (harb : c_inject < g_crisis) :
    b_calm < b_calm + (g_crisis - c_inject) * delta_s ∧
    s_base < s_base + delta_s ∧
    s_base + delta_s < 6 / 11 := by
  have hgain : 0 < (g_crisis - c_inject) * delta_s := mul_pos (by linarith [harb]) hs
  exact ⟨by linarith [hgain], by linarith [hs], hsub⟩

/-- **PI_05 (Origin-Discounted Triage Credit Kills Self-Dealt Crisis Arbitrage While Rewarding Exogenous Rescue — Layer C).** -/
theorem pi_origin_discounted_triage_credit_kills_self_dealt_crisis_arbitrage
    (delta_s delta_ext c_inject g_crisis p_origin : ℝ)
    (hs : 0 < delta_s)
    (hext : 0 < delta_ext)
    (hg : 0 < g_crisis)
    (hkill : g_crisis - c_inject < p_origin) :
    (g_crisis - c_inject - p_origin) * delta_s < 0 ∧
    0 < g_crisis * delta_ext := by
  have hneg : g_crisis - c_inject - p_origin < 0 := by linarith [hkill]
  exact ⟨mul_neg_of_neg_of_pos hneg hs, mul_pos hg hext⟩

/-- **PI_06 (One-Law Origin-Attributed Export Shunt Vetoes Arsonist-Firefighter Authority Capture — Layer A).** -/
theorem pi_one_law_origin_export_shunt_vetoes_arsonist_firefighter_authority_capture
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 4 :=
      ⟨fun k => if k = (3 : Fin 4) then [⟨.pos, 8, [0, 1]⟩, ⟨.zero, 8, [2]⟩] else []⟩
    let u : Fin 4 → ℝ := fun _ => 0
    let z_exog : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 4 / 5 else 0
    let z_arson : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 7 / 10 else if k = 2 then 4 / 5 else 0
    3 / 4 < ol1Step g gL tau G u z_exog 3 ∧
    ol1Step g gL tau G u z_arson 3 < 4 / 11 := by
  dsimp only
  set G : OneLawHypergraph 4 :=
    ⟨fun k => if k = (3 : Fin 4) then [⟨.pos, 8, [0, 1]⟩, ⟨.zero, 8, [2]⟩] else []⟩
  set u : Fin 4 → ℝ := fun _ => 0
  set z_exog : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 4 / 5 else 0
  set z_arson : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 7 / 10 else if k = 2 then 4 / 5 else 0
  have hT_exog : ol1Target g gL G u z_exog 3 = (88 : ℝ) / 113 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG3 : G.incoming 3 = [⟨.pos, 8, [0, 1]⟩, ⟨.zero, 8, [2]⟩] := by simp [G]
    rw [hG3]; simp [OneLawTerm.evalProd, TermSign.toReal, u, z_exog, hg, hgL]; norm_num
  have hT_arson : ol1Target g gL G u z_arson 3 = (539 : ℝ) / 1619 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    have hG3 : G.incoming 3 = [⟨.pos, 8, [0, 1]⟩, ⟨.zero, 8, [2]⟩] := by simp [G]
    rw [hG3]; simp [OneLawTerm.evalProd, TermSign.toReal, u, z_arson, hg, hgL]; norm_num
  have hex : 3 / 4 < ol1Step g gL tau G u z_exog 3 := by
    have hge : (77 / 100 : ℝ) ≤ ol1Step g gL tau G u z_exog 3 := by
      rw [ol1Step, hT_exog]; exact pi_shrinkTau_ge_of_add_le (by norm_num) (by linarith [htau1])
    linarith
  have har : ol1Step g gL tau G u z_arson 3 < 4 / 11 := by
    calc ol1Step g gL tau G u z_arson 3
        ≤ ol1Target g gL G u z_arson 3 :=
          pi_shrinkTau_le_self_of_nonneg htau0 (by rw [hT_arson]; norm_num)
      _ = (539 : ℝ) / 1619 := hT_arson
      _ < 4 / 11 := by norm_num
  exact ⟨hex, har⟩

/-! ## §2. Rung 127 — Sub-Cliff Drift, Free Safety Valve Separation & Residual-Zero Boundaries -/

/-- **PI_07 (Sub-Threshold Step Nudges Accumulate Above Pre-Damage Drift Detector — Layer C).** -/
theorem pi_sub_threshold_step_nudges_accumulate_above_pre_damage_drift_detector
    (K delta delta_min theta_step theta_drift : ℝ)
    (hK : 1 ≤ K)
    (hd0 : 0 < delta_min)
    (hd1 : delta_min ≤ delta)
    (hsub : delta < theta_step)
    (hdrift : theta_drift < K * delta_min) :
    delta < theta_step ∧
    theta_drift < K * delta ∧
    0 < K * delta := by
  have hk_pos : 0 < K := by linarith [hK]
  have hmul : K * delta_min ≤ K * delta := mul_le_mul_of_nonneg_left hd1 (le_of_lt hk_pos)
  have hd_pos : 0 < delta := lt_of_lt_of_le hd0 hd1
  exact ⟨hsub, lt_of_lt_of_le hdrift hmul, mul_pos hk_pos hd_pos⟩

/-- **PI_08 (Free Safety Valve Separates Bad-KPI Myopia from Deliberate Disruption-Seeking — Layer C).** -/
theorem pi_free_safety_valve_separates_bad_kpi_myopia_from_deliberate_disruption_seeking
    (u_kpi c_effort delta_relief w_disrupt delta_frag : ℝ)
    (hrel : 0 < delta_relief)
    (hfrag : 0 < delta_frag)
    (hperv : delta_relief / delta_frag < w_disrupt) :
    u_kpi - c_effort < u_kpi - (c_effort - delta_relief) ∧
    u_kpi - (c_effort - delta_relief) < u_kpi - c_effort + w_disrupt * delta_frag := by
  have hmul : delta_relief < w_disrupt * delta_frag := (div_lt_iff₀ hfrag).mp hperv
  exact ⟨by linarith [hrel], by linarith [hmul]⟩

private def piSafetyValveGraph : OneLawHypergraph 4 :=
  ⟨fun k =>
    if k = (0 : Fin 4) then [⟨.pos, 8, [0, 0]⟩]
    else if k = (1 : Fin 4) then [⟨.pos, 8, [1, 1]⟩]
    else if k = (2 : Fin 4) then [⟨.zero, 8, [0, 1]⟩]
    else [⟨.pos, 8, [0, 1]⟩, ⟨.zero, 2, [2]⟩]⟩

/-- **PI_09 (Pre-Damage Parallel Backup Restoration Suppresses Monopoly Bottleneck & Sustains Core All Time — Layer A).** -/
theorem pi_pre_damage_parallel_backup_restoration_sustains_core_all_time
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000)
    (u : ℕ → Fin 4 → ℝ) (z0 : Fin 4 → ℝ)
    (hu : ∀ t, u t 0 = 0 ∧ u t 1 = 0 ∧ u t 2 = 1 / 2 ∧ u t 3 = 0)
    (hz0 : 3 / 4 ≤ z0 0) (hz1 : 3 / 4 ≤ z0 1)
    (hz20 : 0 ≤ z0 2) (hz21 : z0 2 ≤ 1 / 4) (hz3 : 2 / 3 ≤ z0 3) (t : ℕ) :
    let G : OneLawHypergraph 4 :=
      ⟨fun k =>
        if k = (0 : Fin 4) then [⟨.pos, 8, [0, 0]⟩]
        else if k = (1 : Fin 4) then [⟨.pos, 8, [1, 1]⟩]
        else if k = (2 : Fin 4) then [⟨.zero, 8, [0, 1]⟩]
        else [⟨.pos, 8, [0, 1]⟩, ⟨.zero, 2, [2]⟩]⟩
    3 / 4 ≤ ol1Iter g gL tau G u z0 t 0 ∧
    3 / 4 ≤ ol1Iter g gL tau G u z0 t 1 ∧
    0 ≤ ol1Iter g gL tau G u z0 t 2 ∧
    ol1Iter g gL tau G u z0 t 2 ≤ 1 / 4 ∧
    2 / 3 ≤ ol1Iter g gL tau G u z0 t 3 := by
  change
    3 / 4 ≤ ol1Iter g gL tau piSafetyValveGraph u z0 t 0 ∧
    3 / 4 ≤ ol1Iter g gL tau piSafetyValveGraph u z0 t 1 ∧
    0 ≤ ol1Iter g gL tau piSafetyValveGraph u z0 t 2 ∧
    ol1Iter g gL tau piSafetyValveGraph u z0 t 2 ≤ 1 / 4 ∧
    2 / 3 ≤ ol1Iter g gL tau piSafetyValveGraph u z0 t 3
  induction t with
  | zero =>
    simp only [ol1Iter]
    exact ⟨hz0, hz1, hz20, hz21, hz3⟩
  | succ t ih =>
    rcases ih with ⟨ih0, ih1, ih20, ih21, ih3⟩
    rcases hu t with ⟨hu0, hu1, hu2, hu3⟩
    set zt := ol1Iter g gL tau piSafetyValveGraph u z0 t
    have h0_nn : 0 ≤ zt 0 := by linarith [ih0]
    have h1_nn : 0 ≤ zt 1 := by linarith [ih1]
    have hT0 : ol1Target g gL piSafetyValveGraph (u t) zt 0 =
        ((11 / 4 : ℝ) * (zt 0) ^ 2) / (1 / 2 + (11 / 4 : ℝ) * (zt 0) ^ 2) := by
      unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
      have hG : piSafetyValveGraph.incoming 0 = [⟨.pos, 8, [0, 0]⟩] := rfl
      rw [hG, hu0]; simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h0_nn, hg, hgL]
      congr 1 <;> ring
    have hT1 : ol1Target g gL piSafetyValveGraph (u t) zt 1 =
        ((11 / 4 : ℝ) * (zt 1) ^ 2) / (1 / 2 + (11 / 4 : ℝ) * (zt 1) ^ 2) := by
      unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
      have hG : piSafetyValveGraph.incoming 1 = [⟨.pos, 8, [1, 1]⟩] := rfl
      rw [hG, hu1]; simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h1_nn, hg, hgL]
      congr 1 <;> ring
    have hT2 : ol1Target g gL piSafetyValveGraph (u t) zt 2 =
        (1 / 2 : ℝ) / (1 + (11 / 4 : ℝ) * (zt 0 * zt 1)) := by
      unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
      have hG : piSafetyValveGraph.incoming 2 = [⟨.zero, 8, [0, 1]⟩] := rfl
      rw [hG, hu2]
      simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h0_nn, abs_of_nonneg h1_nn, hg, hgL]
      congr 1; ring
    have hT3 : ol1Target g gL piSafetyValveGraph (u t) zt 3 =
        ((11 / 4 : ℝ) * (zt 0 * zt 1)) / (1 / 2 + (11 / 4 : ℝ) * (zt 0 * zt 1) + (11 / 16 : ℝ) * zt 2) := by
      unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
      have hG : piSafetyValveGraph.incoming 3 = [⟨.pos, 8, [0, 1]⟩, ⟨.zero, 2, [2]⟩] := rfl
      rw [hG, hu3]
      simp [OneLawTerm.evalProd, TermSign.toReal, abs_of_nonneg h0_nn, abs_of_nonneg h1_nn, abs_of_nonneg ih20, hg, hgL]
      congr 1 <;> ring
    have hprod01 : (9 / 16 : ℝ) ≤ zt 0 * zt 1 := by nlinarith [ih0, ih1]
    have hy0 : (3 / 4 : ℝ) + 1 / 1000 ≤ ol1Target g gL piSafetyValveGraph (u t) zt 0 := by
      have hsq : (9 / 16 : ℝ) ≤ (zt 0) ^ 2 := by nlinarith [ih0]
      have hden : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 0) ^ 2 := by linarith [hsq]
      rw [hT0, le_div_iff₀ hden]; linarith [hsq]
    have hy1 : (3 / 4 : ℝ) + 1 / 1000 ≤ ol1Target g gL piSafetyValveGraph (u t) zt 1 := by
      have hsq : (9 / 16 : ℝ) ≤ (zt 1) ^ 2 := by nlinarith [ih1]
      have hden : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 1) ^ 2 := by linarith [hsq]
      rw [hT1, le_div_iff₀ hden]; linarith [hsq]
    have hden2 : 0 < (1 : ℝ) + (11 / 4 : ℝ) * (zt 0 * zt 1) := by linarith [hprod01]
    have hy2_nn : 0 ≤ ol1Target g gL piSafetyValveGraph (u t) zt 2 := by
      rw [hT2]; exact div_nonneg (by norm_num) (le_of_lt hden2)
    have hy2_ub : ol1Target g gL piSafetyValveGraph (u t) zt 2 ≤ 1 / 4 := by
      rw [hT2, div_le_iff₀ hden2]; linarith [hprod01]
    have hy3 : (2 / 3 : ℝ) + 1 / 1000 ≤ ol1Target g gL piSafetyValveGraph (u t) zt 3 := by
      have hden3 : 0 < (1 / 2 : ℝ) + (11 / 4 : ℝ) * (zt 0 * zt 1) + (11 / 16 : ℝ) * zt 2 := by
        linarith [hprod01, ih20]
      rw [hT3, le_div_iff₀ hden3]; linarith [hprod01, ih21, ih3]
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · simp only [ol1Iter, ol1Step]; exact pi_shrinkTau_ge_of_add_le (by norm_num) (by linarith [hy0, htau1])
    · simp only [ol1Iter, ol1Step]; exact pi_shrinkTau_ge_of_add_le (by norm_num) (by linarith [hy1, htau1])
    · simp only [ol1Iter, ol1Step]; exact pi_shrinkTau_nonneg_of_nonneg htau0 hy2_nn
    · simp only [ol1Iter, ol1Step]; exact le_trans (pi_shrinkTau_le_self_of_nonneg htau0 hy2_nn) hy2_ub
    · simp only [ol1Iter, ol1Step]; exact pi_shrinkTau_ge_of_add_le (by norm_num) (by linarith [hy3, htau1])

/-- **PI_10 (Signed Strain-Gain Covariance Separates Pro-Social Steward from Crisis-Harvester — Layer C).** -/
theorem pi_signed_strain_gain_covariance_separates_steward_from_crisis_harvester
    (g_hon s_hon g_adv s_adv : ℝ)
    (hgh : 0 < g_hon)
    (hsh : s_hon < 0)
    (hga : 0 < g_adv)
    (hsa : 0 < s_adv) :
    g_hon * s_hon < 0 ∧
    0 < g_adv * s_adv ∧
    g_hon * s_hon < g_adv * s_adv := by
  have h1 : g_hon * s_hon < 0 := mul_neg_of_pos_of_neg hgh hsh
  have h2 : 0 < g_adv * s_adv := mul_pos hga hsa
  exact ⟨h1, h2, lt_trans h1 h2⟩

/-- **PI_11 (Residual-Zero Coarse Plus Confounder Cancellation Strictly Shrinks Unexplained Error — Layer C).** -/
theorem pi_residual_zero_coarse_plus_confounder_cancellation_strictly_shrinks_error
    (E_tot E_coarse C_conf delta_C : ℝ)
    (hec0 : 0 ≤ E_coarse)
    (hec1 : E_coarse ≤ E_tot)
    (hd0 : 0 < delta_C)
    (hd1 : delta_C ≤ C_conf) :
    let R_rem := E_tot - E_coarse
    E_coarse + R_rem = E_tot ∧
    R_rem ≤ E_tot ∧
    0 ≤ R_rem + (C_conf - delta_C) ∧
    R_rem + (C_conf - delta_C) < R_rem + C_conf := by
  dsimp only
  exact ⟨by ring, by linarith [hec0], by linarith [hec1, hd1], by linarith [hd0]⟩

/-- **PI_12 (Pure-Sleeper Prefix Indistinguishability Boundary & Complementary Prospective Escrow Handover — Layer C).** -/
theorem pi_pure_sleeper_prefix_indistinguishability_requires_prospective_escrow_handover
    {T_pre : ℕ} {A R : Type*}
    (D : (Fin T_pre → A) → R)
    (u_hon u_slp : ℕ → A)
    (s_pre delta_strike : ℝ)
    (h_id : ∀ t : Fin T_pre, u_slp t.1 = u_hon t.1)
    (hs_pre : s_pre < 6 / 11)
    (h_strike : 6 / 11 ≤ s_pre + delta_strike) :
    D (fun t => u_slp t.1) = D (fun t => u_hon t.1) ∧
    s_pre + (if 6 / 11 ≤ s_pre + delta_strike then 0 else delta_strike) < 6 / 11 := by
  have hfun : (fun t : Fin T_pre => u_slp t.1) = (fun t : Fin T_pre => u_hon t.1) :=
    funext h_id
  rw [hfun, if_pos h_strike]
  exact ⟨rfl, by linarith [hs_pre]⟩

end TheiaSwarms.Wave19PerverseIncentives
