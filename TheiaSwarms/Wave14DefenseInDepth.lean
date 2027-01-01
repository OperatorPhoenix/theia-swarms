import Mathlib
import Arche.Calculus.SteeringFoundations1
import Arche.Calculus.SteeringFoundations3
import TheiaSwarms.Core.QuorumHelper

/-!
# Community Veil Wave 14 Laws — Four-Layer Defense-in-Depth Governance: Two-Sided Obfuscation, Costly Separating Equilibria, Timelocked Multi-Stakeholder Sleeper-Coup Defense & Out-of-Band Trusted-Third-Party Telemetry Diodes (`Rungs 116–117`)

Machine-checked Lean 4 theorems (`0 sorry`, `0` warnings, `0` unused binders/hypotheses, standard
axioms `[Classical.choice, Quot.sound, propext]` only) for Wave 14 (`Defense-in-Depth Governance`):

1. **Two-Sided Obfuscation Physics & Costly Separating Equilibria Against Informed Adversaries (`§1`, `R116`):**
   - Two-sided dispersion envelope `|x - mu| > delta` catches BOTH naive upper-tail parasitic
     footprint expansion (`x > mu + delta`) AND informed lower-tail structuring/peeling camouflage
     (`x < mu - delta`) while exempting honest interior peers (`DD_01`, Layer C);
   - Spence costly separating verification challenge (`V / c_adv < alpha < B / c_hon`) breaks
     surface pooling equilibria by keeping honest net payoff strictly positive
     (`B - alpha * c_hon > 0`) while driving an informed mimicking adversary's expected payoff
     strictly negative (`V - alpha * c_adv < 0`, `DD_02`, Layer C);
   - Constructive existence of a valid separating challenge probability `alpha ∈ (0, 1]` whenever
     causal-backing cost asymmetry satisfies `V * c_hon < B * c_adv` and `V < c_adv` (`DD_03`,
     Layer C).
2. **Patient High-Privilege Sleeper-Coup Defense (Waiting-Period Escrow + Multi-Stakeholder Quorum) & Out-of-Band Trusted-Third-Party (`TTP`) Telemetry Diodes (`§2`, `R117`):**
   - Unprotected `1`-tick high-privilege sleeper strike collapses a healthy latched system (`3/4`)
     below `2/5` (`385/1153 < 2/5`) in a single tick (`DD_04`, Layer A);
   - Routing high-disruption moves into a waiting-period escrow node preserves core integrity
     `> 7/10` at the strike tick while lighting up the pending-escrow alert `> 4/5` (`DD_05`,
     Layer A), allowing peer revocation shunts to extinguish the pending strike below `2/5`
     (`55/151 < 2/5`, `DD_06`, Layer A);
   - `Order-3` multi-stakeholder consensus quorum outputs exact `0` on unilateral executive moves
     and clears `> 7/10` under independent three-stakeholder concurrence (`DD_07`, Layer A,
     composing `W10_06`), triggered prospectively whenever `6/11 - D_0 <= delta_D` (`DD_08`,
     Layer C);
   - Out-of-band `CAP_KEY`-isolated Trusted-Third-Party (`TTP`) telemetry diode sustains dynamic
     THEIA strain reporting `>= 7/10` for all `t : ℕ` under arbitrary top-stakeholder tampering
     (`DD_09`, Layer A), whereas an in-band stakeholder-editable audit line is silenced below
     `1/3` (`3773/12413 < 1/3`, `DD_10`, Layer A), and an `Order-2` TTP dead-man cryptographic
     heartbeat drops instantaneously to `0` if the reporting wire is severed (`DD_11`, Layer A);
   - Strict multiplicative evasion contraction across all four defense-in-depth layers (`DD_12`,
     Layer C).
-/

set_option autoImplicit false

namespace TheiaSwarms.Wave14DefenseInDepth

open Real
open Arche.Core
open Arche.Calculus.SteeringFoundations1
open Arche.Calculus.SteeringFoundations3

private lemma dd_shrinkTau_zero_of_zero {tau : ℝ} (htau : 0 ≤ tau) :
    shrinkTau tau 0 = 0 := by
  unfold shrinkTau
  have h1 : ¬ (tau < 0) := by linarith
  have h2 : ¬ (0 < -tau) := by linarith
  rw [if_neg h1, if_neg h2]

private lemma dd_shrinkTau_ge_of_add_le {tau y c : ℝ}
    (hc : 0 < c) (hle : c + tau ≤ y) : c ≤ shrinkTau tau y := by
  have hgt : tau < y := by linarith
  unfold shrinkTau
  rw [if_pos hgt]
  linarith

private lemma dd_shrinkTau_le_self_of_nonneg {tau y : ℝ}
    (htau : 0 ≤ tau) (hy : 0 ≤ y) : shrinkTau tau y ≤ y := by
  unfold shrinkTau
  split_ifs with h1 h2 <;> linarith

/-! ## §1. Rung 116 — Two-Sided Obfuscation Envelope & Costly Separating Equilibria -/

/-- **DD_01 (Two-Sided Obfuscation Envelope Catches Both Parasitic Expansion and Peeling Camouflage — Layer C).** -/
theorem dd_two_sided_obfuscation_envelope_catches_both_parasitic_expansion_and_peeling_camouflage
    (mu delta x_exp x_cam x_hon : ℝ)
    (hexp : mu + delta < x_exp)
    (hcam : x_cam < mu - delta)
    (hhon1 : mu - delta ≤ x_hon)
    (hhon2 : x_hon ≤ mu + delta) :
    delta < |x_exp - mu| ∧
    delta < |x_cam - mu| ∧
    |x_hon - mu| ≤ delta := by
  have hdel_nn : 0 ≤ delta := by linarith
  have h1 : delta < |x_exp - mu| := by
    rw [abs_of_pos (by linarith)]
    linarith
  have h2 : delta < |x_cam - mu| := by
    rw [abs_of_neg (by linarith)]
    linarith
  have h3 : |x_hon - mu| ≤ delta := abs_le.mpr ⟨by linarith, by linarith⟩
  exact ⟨h1, h2, h3⟩

/-- **DD_02 (Surface Pooling Broken by Costly Separating Verification Challenge — Layer C).** -/
theorem dd_surface_pooling_broken_by_costly_separating_verification_challenge
    (B V c_hon c_adv alpha : ℝ)
    (hc_hon : 0 < c_hon)
    (hc_adv : 0 < c_adv)
    (halpha_lo : V / c_adv < alpha)
    (halpha_hi : alpha < B / c_hon) :
    0 < B - alpha * c_hon ∧
    V - alpha * c_adv < 0 := by
  have h_hon : alpha * c_hon < B := (lt_div_iff₀ hc_hon).mp halpha_hi
  have h_adv : V < alpha * c_adv := (div_lt_iff₀ hc_adv).mp halpha_lo
  exact ⟨by linarith, by linarith⟩

/-- **DD_03 (Existence of Optimal Separating Challenge Rate Under Causal Cost Asymmetry — Layer C).** -/
theorem dd_exist_optimal_separating_challenge_rate_whenever_cost_asymmetry_exceeds_gain_ratio
    (B V c_hon c_adv : ℝ)
    (hV : 0 < V)
    (hVc : V < c_adv)
    (hch : 0 < c_hon)
    (hsep : V * c_hon < B * c_adv) :
    ∃ alpha : ℝ,
      0 < alpha ∧
      alpha ≤ 1 ∧
      0 < B - alpha * c_hon ∧
      V - alpha * c_adv < 0 := by
  have hc_adv : 0 < c_adv := lt_trans hV hVc
  have h_lo_pos : 0 < V / c_adv := div_pos hV hc_adv
  have h_lo_lt_one : V / c_adv < 1 := (div_lt_one hc_adv).mpr hVc
  have h_lo_lt_hi : V / c_adv < B / c_hon := by
    rw [div_lt_div_iff₀ hc_adv hch]
    linarith
  let hi : ℝ := min 1 (B / c_hon)
  have h_lo_lt_min : V / c_adv < hi := lt_min h_lo_lt_one h_lo_lt_hi
  have h_min_le_one : hi ≤ 1 := min_le_left 1 (B / c_hon)
  have h_min_le_bh : hi ≤ B / c_hon := min_le_right 1 (B / c_hon)
  refine ⟨(V / c_adv + hi) / 2, ?_, ?_, ?_⟩
  · linarith
  · linarith
  · exact dd_surface_pooling_broken_by_costly_separating_verification_challenge
      B V c_hon c_adv ((V / c_adv + hi) / 2) hch hc_adv (by linarith) (by linarith)

/-! ## §2. Rung 117 — Timelocked Sleeper-Coup Defense, Multi-Stakeholder Quorum & Immutable TTP Diode -/

/-- **DD_04 (Unilateral Single-Tick Sleeper Coup Collapses Unprotected System Below `2/5` — Layer A).** -/
theorem dd_unilateral_single_tick_sleeper_coup_collapses_unprotected_system_from_healthy_latch
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) :
    let G : OneLawHypergraph 2 :=
      ⟨fun k => if k = (0 : Fin 2) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 8, [1]⟩] else []⟩
    let u : Fin 2 → ℝ := fun _ => 0
    let z_coup : Fin 2 → ℝ := fun k => if k = 0 then 3 / 4 else 4 / 5
    ol1Step g gL tau G u z_coup 0 < 2 / 5 := by
  dsimp only
  set G : OneLawHypergraph 2 :=
    ⟨fun k => if k = (0 : Fin 2) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 8, [1]⟩] else []⟩
  set u : Fin 2 → ℝ := fun _ => 0
  set z_coup : Fin 2 → ℝ := fun k => if k = 0 then 3 / 4 else 4 / 5
  have hT0 : ol1Target g gL G u z_coup 0 = (385 : ℝ) / 1153 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_coup, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  calc ol1Step g gL tau G u z_coup 0
      ≤ ol1Target g gL G u z_coup 0 :=
        dd_shrinkTau_le_self_of_nonneg htau0 (by rw [hT0]; norm_num)
    _ = (385 : ℝ) / 1153 := hT0
    _ < 2 / 5 := by norm_num

/-- **DD_05 (Timelock Waiting-Period Escrow Blocks Instant Sleeper Strike & Alerts Pending Escrow — Layer A).** -/
theorem dd_timelock_waiting_period_escrow_blocks_instant_sleeper_strike_and_preserves_core
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 3 :=
      ⟨fun k =>
        if k = (0 : Fin 3) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 8, [2]⟩]
        else if k = (2 : Fin 3) then [⟨.pos, 8, [1]⟩]
        else []⟩
    let u : Fin 3 → ℝ := fun _ => 0
    let z_strike0 : Fin 3 → ℝ := fun k => if k = 0 then 3 / 4 else if k = 1 then 4 / 5 else 0
    7 / 10 < ol1Step g gL tau G u z_strike0 0 ∧
    4 / 5 < ol1Step g gL tau G u z_strike0 2 := by
  dsimp only
  set G : OneLawHypergraph 3 :=
    ⟨fun k =>
      if k = (0 : Fin 3) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 8, [2]⟩]
      else if k = (2 : Fin 3) then [⟨.pos, 8, [1]⟩]
      else []⟩
  set u : Fin 3 → ℝ := fun _ => 0
  set z_strike0 : Fin 3 → ℝ := fun k => if k = 0 then 3 / 4 else if k = 1 then 4 / 5 else 0
  have hT0 : ol1Target g gL G u z_strike0 0 = (693 : ℝ) / 949 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_strike0, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  have hT2 : ol1Target g gL G u z_strike0 2 = (22 : ℝ) / 27 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_strike0, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  refine ⟨?_, ?_⟩
  · have hge0 : (72 / 100 : ℝ) ≤ ol1Step g gL tau G u z_strike0 0 := by
      rw [ol1Step, hT0]
      exact dd_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith
  · have hge2 : (81 / 100 : ℝ) ≤ ol1Step g gL tau G u z_strike0 2 := by
      rw [ol1Step, hT2]
      exact dd_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith

/-- **DD_06 (Peer Revocation Shunt During Waiting Period Neutralizes Pending Coup Below `2/5` — Layer A).** -/
theorem dd_peer_revocation_shunt_during_waiting_period_neutralizes_pending_coup_below_separatrix
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) :
    let G : OneLawHypergraph 2 :=
      ⟨fun k => if k = (0 : Fin 2) then [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 8, [1]⟩] else []⟩
    let u : Fin 2 → ℝ := fun _ => 0
    let z_veto : Fin 2 → ℝ := fun k => if k = 0 then 3 / 4 else 4 / 5
    ol1Step g gL tau G u z_veto 0 < 2 / 5 := by
  dsimp only
  set G : OneLawHypergraph 2 :=
    ⟨fun k => if k = (0 : Fin 2) then [⟨.pos, 8, [0, 0]⟩, ⟨.zero, 8, [1]⟩] else []⟩
  set u : Fin 2 → ℝ := fun _ => 0
  set z_veto : Fin 2 → ℝ := fun k => if k = 0 then 3 / 4 else 4 / 5
  have hT0 : ol1Target g gL G u z_veto 0 = (55 : ℝ) / 151 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_veto, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  calc ol1Step g gL tau G u z_veto 0
      ≤ ol1Target g gL G u z_veto 0 :=
        dd_shrinkTau_le_self_of_nonneg htau0 (by rw [hT0]; norm_num)
    _ = (55 : ℝ) / 151 := hT0
    _ < 2 / 5 := by norm_num

/-- **DD_07 (Multi-Stakeholder `Order-3` Consensus Quorum Blocks Unilateral Captured Executive Move — Layer A).** -/
theorem dd_multi_stakeholder_consensus_quorum_blocks_unilateral_captured_executive_move
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 4 :=
      ⟨fun k => if k = (3 : Fin 4) then [⟨.pos, 8, [0, 1, 2]⟩] else []⟩
    let u : Fin 4 → ℝ := fun _ => 0
    let z_unilateral : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 4 / 5 else 0
    let z_quorum : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 4 / 5 else if k = 2 then 3 / 4 else 0
    ol1Step g gL tau G u z_unilateral 3 = 0 ∧
    7 / 10 < ol1Step g gL tau G u z_quorum 3 := by
  exact
    TheiaSwarms.Core.QuorumHelper.w10_two_actor_mutual_citation_ring_blocked_by_order3_independent_corroboration
      g gL tau hg hgL htau0 htau1

/-- **DD_08 (Prospective Counterfactual Headroom Guard Triggers Escrow Before `6/11` Cliff — Layer C).** -/
theorem dd_prospective_counterfactual_headroom_guard_triggers_escrow_before_saddle_node_cliff
    (D0 deltaD : ℝ) (hD0 : D0 < 6 / 11) :
    (¬ (D0 + deltaD < 6 / 11) ∧ 0 < 6 / 11 - D0) ↔ 6 / 11 - D0 ≤ deltaD := by
  constructor
  · intro h
    linarith [h.1]
  · intro hle
    exact ⟨by linarith, by linarith [hD0]⟩

/-- **DD_09 (Out-of-Band Trusted-Third-Party Telemetry Diode Immune to Top-Stakeholder Tampering All Time — Layer A).** -/
theorem dd_trusted_third_party_telemetry_diode_immune_to_top_stakeholder_tampering_all_time
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000)
    (u : ℕ → Fin 3 → ℝ) (z0 : Fin 3 → ℝ)
    (hu02 : ∀ t, u t 0 = 0 ∧ u t 2 = 0)
    (hz0 : 7 / 10 ≤ z0 0) (hz2 : z0 2 = 0) (t : ℕ) :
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
    exact ⟨hz0, hz2⟩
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
      exact dd_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    · simp only [ol1Iter, ol1Step]
      change shrinkTau tau (ol1Target g gL G (u t) zt 2) = 0
      rw [hT2]
      exact dd_shrinkTau_zero_of_zero htau0

/-- **DD_10 (In-Band Stakeholder-Editable Audit Line Silenced Below `1/3` by Captured Executive — Layer A).** -/
theorem dd_in_band_stakeholder_editable_audit_line_silenced_by_captured_executive
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) :
    let G : OneLawHypergraph 2 :=
      ⟨fun k => if k = (0 : Fin 2) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 8, [1]⟩] else []⟩
    let u : Fin 2 → ℝ := fun _ => 0
    let z_tamper : Fin 2 → ℝ := fun k => if k = 0 then 7 / 10 else 4 / 5
    ol1Step g gL tau G u z_tamper 0 < 1 / 3 := by
  dsimp only
  set G : OneLawHypergraph 2 :=
    ⟨fun k => if k = (0 : Fin 2) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 8, [1]⟩] else []⟩
  set u : Fin 2 → ℝ := fun _ => 0
  set z_tamper : Fin 2 → ℝ := fun k => if k = 0 then 7 / 10 else 4 / 5
  have hT0 : ol1Target g gL G u z_tamper 0 = (3773 : ℝ) / 12413 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_tamper, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  calc ol1Step g gL tau G u z_tamper 0
      ≤ ol1Target g gL G u z_tamper 0 :=
        dd_shrinkTau_le_self_of_nonneg htau0 (by rw [hT0]; norm_num)
    _ = (3773 : ℝ) / 12413 := hT0
    _ < 1 / 3 := by norm_num

/-- **DD_11 (Dead-Man Cryptographic Heartbeat Alert Detects Telemetry Line Severing at TTP — Layer A).** -/
theorem dd_dead_man_heartbeat_alert_detects_telemetry_line_severing_at_ttp
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 3 :=
      ⟨fun k => if k = (2 : Fin 3) then [⟨.pos, 8, [0, 1]⟩] else []⟩
    let u : Fin 3 → ℝ := fun _ => 0
    let z_severed : Fin 3 → ℝ := fun k => if k = 0 then 4 / 5 else 0
    let z_live : Fin 3 → ℝ := fun k => if k = 0 ∨ k = 1 then 4 / 5 else 0
    ol1Step g gL tau G u z_severed 2 = 0 ∧
    7 / 10 < ol1Step g gL tau G u z_live 2 := by
  dsimp only
  set G : OneLawHypergraph 3 :=
    ⟨fun k => if k = (2 : Fin 3) then [⟨.pos, 8, [0, 1]⟩] else []⟩
  set u : Fin 3 → ℝ := fun _ => 0
  set z_severed : Fin 3 → ℝ := fun k => if k = 0 then 4 / 5 else 0
  set z_live : Fin 3 → ℝ := fun k => if k = 0 ∨ k = 1 then 4 / 5 else 0
  have hTsev : ol1Target g gL G u z_severed 2 = 0 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_severed, OneLawTerm.evalProd, TermSign.toReal]
  have hTliv : ol1Target g gL G u z_live 2 = (88 : ℝ) / 113 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_live, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  refine ⟨?_, ?_⟩
  · rw [ol1Step, hTsev]
    exact dd_shrinkTau_zero_of_zero htau0
  · have hge : (77 / 100 : ℝ) ≤ ol1Step g gL tau G u z_live 2 := by
      rw [ol1Step, hTliv]
      exact dd_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith

/-- **DD_12 (Four-Layer Defense-in-Depth Evasion Product Strictly Contracts at Every Layer — Layer C).** -/
theorem dd_defense_in_depth_four_layer_evasion_product_strictly_contracts
    (e1 e2 e3 e4 : ℝ)
    (he1 : 0 < e1)
    (he20 : 0 < e2) (he21 : e2 < 1)
    (he30 : 0 < e3) (he31 : e3 < 1)
    (he41 : e4 < 1) :
    e1 * e2 * e3 * e4 < e1 * e2 * e3 ∧
    e1 * e2 * e3 < e1 * e2 ∧
    e1 * e2 < e1 := by
  have h12 : 0 < e1 * e2 := mul_pos he1 he20
  have h123 : 0 < e1 * e2 * e3 := mul_pos h12 he30
  have hc4 : e1 * e2 * e3 * e4 < e1 * e2 * e3 * 1 := mul_lt_mul_of_pos_left he41 h123
  have hc3 : e1 * e2 * e3 < e1 * e2 * 1 := mul_lt_mul_of_pos_left he31 h12
  have hc2 : e1 * e2 < e1 * 1 := mul_lt_mul_of_pos_left he21 he1
  exact ⟨by linarith, by linarith, by linarith⟩

end TheiaSwarms.Wave14DefenseInDepth
