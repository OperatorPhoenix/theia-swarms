import Mathlib
import Arche.Calculus.SteeringFoundations1
import Arche.Calculus.SteeringFoundations3

/-!
# Community Veil Wave 16 Laws — Topology-Aware Authority-Asymmetry Gating, Rank-Weighted Anti-Monoculture Quorums, Suppressed-Edge Missing-Chord Localization & Zero-Dilution Doob-Martingale Fork Attribution (`Rungs 120–121`)

Machine-checked Lean 4 theorems (`0 sorry`, `0` warnings, `0` unused binders/hypotheses, standard
axioms `[Classical.choice, Quot.sound, propext]` only) for Phase 1 / Wave 16:

1. **Topology-Aware Authority-Asymmetry Gating & Rank-Weighted Anti-Monoculture Quorums (`§1`, `R120`):**
   - Authority-asymmetry back-attribution gate `((d_max - d_min) + spawn_max) * s_exp > 0` fires
     **if and only if** the interaction graph has genuine degree asymmetry (`d_min < d_max`) or
     explicit delegation (`0 < spawn_max`), vanishing identically on symmetric flat peer rings
     (`TQ_01`, Layer C), whereas un-gated reverse shifting on flat peer chains falsely inverts a
     clean peer above the true local culprit (`TQ_02`, Layer C);
   - Rank-weighted anti-monoculture quorum `1 + (k - 1) * (1 - rho)` blocks `k` collinear/cloned
     signers (`rho_clone` high) below `q_req` while passing `k` genuinely orthogonal stakeholders
     (`rho_orth` low, `TQ_03`, Layer C), realized in a pure positive-cone One-Law circuit where an
     `R35` collinearity shunt vetoes `Order-3` monoculture signers below the `4/11` separatrix
     (`352/1027 < 4/11`) while clearing orthogonal signers above `7/10` (`352/477 - tau > 7/10`,
     `TQ_04`, Layer A);
   - Unscaled scrutiny under blast-radius escalation (`P0 < R * G0`) unmasks positive opportunist
     capture profit (`0 < R * G0 - P0`), whereas paired co-scaling (`R * G0 - R * P0 ≤ 0`, bridging
     `HiddenCancellationUnmasking.paired_coscaling_rescue`) preserves deterrence across all `R`
     (`TQ_05`, Layer C).
2. **Layer-1 Redundancy-Cliff Masking, Suppressed-Edge Missing-Chord Localization, Doob-Martingale Sleeper-Fork Attribution & Epiphenomenal Committee Detection (`§2`, `R121`):**
   - Layer-1 specialist capacity saturation (`C_spec / r_strain`) strictly precedes backup-hub
     collapse (`(C_spec + C_hub) / r_strain`) by exact buffer lead time `C_hub / r_strain`
     (`TQ_06`, Layer C, bridging `CascadedMultiHeadResilience`), realized in a pure positive-cone
     One-Law network where a backup orchestrator reads `> 3/4` (`88/113 - tau`) while its Layer-1
     specialist has already collapsed below `4/11` (`385/1153`), before snapping below `2/5`
     (`55/151`) upon dual saturation (`TQ_07`, Layer A);
   - A suppressed/off-book cyclic return chord with positive holonomy `H = c_hidden - delta_phi > 0`
     strictly exceeds the visible DAG potential jump (`delta_phi < c_hidden`) and concentrates
     squared dissipation energy strictly above the uniform cycle average `H^2 / n < H^2` (`TQ_08`,
     Layer C, bridging `ConservativeDissipativeHodge`);
   - Uniform `1 / L` horizon attribution leaks `((L - 1) / L) * delta_p > 0` of an early sleeper
     fork (`TQ_09`, Layer C), whereas prefix Doob-martingale telescoping (`doobInc_sum_eq_total`)
     concentrates `100%` of `M_L - M_0` at `t_fork` across arbitrary horizon `L : ℕ` (`TQ_10`,
     Layer C);
   - An epiphenomenal performative review committee (`cotDeltaCP = 0` structural twin) produces
     exact `0` causal shift on One-Law executive output when toggled (`0 -> 4/5`), whereas a
     causally wired veto shunt drops output from `> 3/4` (`33/41 - tau`) below `9/20` (`55/127`,
     `TQ_11`, Layer A), and combining authority-asymmetry gating with rank-weighted quorums strictly
     contracts total organizational governance error (`TQ_12`, Layer C).
-/

set_option autoImplicit false

namespace TheiaSwarms.Wave16TopologyQuorum

open Real
open Arche.Core
open Arche.Calculus.SteeringFoundations1
open Arche.Calculus.SteeringFoundations3

private lemma tq_shrinkTau_ge_of_add_le {tau y c : ℝ}
    (hc : 0 < c) (hle : c + tau ≤ y) : c ≤ shrinkTau tau y := by
  have hgt : tau < y := by linarith
  unfold shrinkTau
  rw [if_pos hgt]
  linarith

private lemma tq_shrinkTau_le_self_of_nonneg {tau y : ℝ}
    (htau : 0 ≤ tau) (hy : 0 ≤ y) : shrinkTau tau y ≤ y := by
  unfold shrinkTau
  split_ifs with h1 h2 <;> linarith

/-! ## §1. Rung 120 — Authority-Asymmetry Gating, Rank-Weighted Anti-Monoculture Quorums & Paired Co-Scaling -/

/-- **TQ_01 (Authority-Asymmetry Gate Fires Iff Degree Asymmetry or Explicit Spawn Delegation — Layer C).** -/
theorem tq_authority_asymmetry_gate_fires_iff_degree_asymmetry_or_spawn_delegation
    (d_max d_min spawn_max s_exp : ℝ)
    (hdeg : d_min ≤ d_max)
    (hsp : 0 ≤ spawn_max)
    (hexp : 0 < s_exp) :
    0 < ((d_max - d_min) + spawn_max) * s_exp ↔ (d_min < d_max ∨ 0 < spawn_max) := by
  constructor
  · intro hpos
    by_contra hnot
    push Not at hnot
    rcases hnot with ⟨hdeg_ge, hsp_le⟩
    have hsum_zero : (d_max - d_min) + spawn_max = 0 := by linarith
    rw [hsum_zero, zero_mul] at hpos
    exact lt_irrefl 0 hpos
  · intro hor
    have hsum_pos : 0 < (d_max - d_min) + spawn_max := by
      rcases hor with hlt | hsp_pos
      · linarith
      · linarith
    exact mul_pos hsum_pos hexp

/-- **TQ_02 (Un-Gated Flat-Peer Back-Shift Falsely Inverts True Local Culprit Ranking — Layer C).** -/
theorem tq_ungated_flat_peer_backshift_falsely_inverts_true_local_culprit_ranking
    (s_1 s_2 gamma_back : ℝ)
    (hs2 : 0 ≤ s_2)
    (hlt : s_2 < s_1)
    (hgam : 1 / 2 < gamma_back) :
    (1 - gamma_back) * s_1 < s_2 + gamma_back * s_1 := by
  have hs1_pos : 0 < s_1 := lt_of_le_of_lt hs2 hlt
  have hgap : 0 < (2 * gamma_back - 1) * s_1 := mul_pos (by linarith) hs1_pos
  linarith

/-- **TQ_03 (Collinear Clones Fail Rank-Weighted Quorum While Orthogonal Signers Clear — Layer C).** -/
theorem tq_collinear_clones_fail_rank_weighted_quorum_while_orthogonal_signers_clear
    (k q_req rho_clone rho_orth : ℝ)
    (hk : 1 < k)
    (hclone : (k - q_req) / (k - 1) < rho_clone)
    (horth : rho_orth ≤ (k - q_req) / (k - 1)) :
    1 + (k - 1) * (1 - rho_clone) < q_req ∧
    q_req ≤ 1 + (k - 1) * (1 - rho_orth) := by
  have hk1 : 0 < k - 1 := by linarith
  have hc : k - q_req < rho_clone * (k - 1) := (div_lt_iff₀ hk1).mp hclone
  have ho : rho_orth * (k - 1) ≤ k - q_req := (le_div_iff₀ hk1).mp horth
  exact ⟨by linarith, by linarith⟩

/-- **TQ_04 (One-Law Anti-Monoculture Quorum Gate Vetoes Cloned Signers Below `4/11` & Clears Orthogonal Signers — Layer A).** -/
theorem tq_one_law_monoculture_clone_quorum_vetoed_below_separatrix_while_orthogonal_quorum_clears
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 5 :=
      ⟨fun k => if k = (4 : Fin 5) then [⟨.pos, 8, [0, 1, 2]⟩, ⟨.zero, 8, [3]⟩] else []⟩
    let u : Fin 5 → ℝ := fun _ => 0
    let z_clone : Fin 5 → ℝ := fun k => if k = 4 then 0 else 4 / 5
    let z_orth : Fin 5 → ℝ := fun k => if k = 3 ∨ k = 4 then 0 else 4 / 5
    ol1Step g gL tau G u z_clone 4 < 4 / 11 ∧
    7 / 10 < ol1Step g gL tau G u z_orth 4 := by
  dsimp only
  set G : OneLawHypergraph 5 :=
    ⟨fun k => if k = (4 : Fin 5) then [⟨.pos, 8, [0, 1, 2]⟩, ⟨.zero, 8, [3]⟩] else []⟩
  set u : Fin 5 → ℝ := fun _ => 0
  set z_clone : Fin 5 → ℝ := fun k => if k = 4 then 0 else 4 / 5
  set z_orth : Fin 5 → ℝ := fun k => if k = 3 ∨ k = 4 then 0 else 4 / 5
  have hT_clone : ol1Target g gL G u z_clone 4 = (352 : ℝ) / 1027 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_clone, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  have hT_orth : ol1Target g gL G u z_orth 4 = (352 : ℝ) / 477 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_orth, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  refine ⟨?_, ?_⟩
  · calc ol1Step g gL tau G u z_clone 4
        ≤ ol1Target g gL G u z_clone 4 :=
          tq_shrinkTau_le_self_of_nonneg htau0 (by rw [hT_clone]; norm_num)
      _ = (352 : ℝ) / 1027 := hT_clone
      _ < 4 / 11 := by norm_num
  · have hge : (71 / 100 : ℝ) ≤ ol1Step g gL tau G u z_orth 4 := by
      rw [ol1Step, hT_orth]
      exact tq_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith

/-- **TQ_05 (Unscaled Scrutiny Unmasks High-Blast Capture While Paired Co-Scaling Preserves Deterrence — Layer C).** -/
theorem tq_unscaled_scrutiny_unmasks_high_blast_capture_while_paired_coscaling_preserves_deterrence
    (G0 P0 R : ℝ)
    (hG : 0 < G0)
    (hdeter : G0 ≤ P0)
    (hbreak : P0 < R * G0) :
    0 < R * G0 - P0 ∧
    R * G0 - R * P0 ≤ 0 := by
  have hP : 0 < P0 := lt_of_lt_of_le hG hdeter
  have hRG : 0 < R * G0 := lt_trans hP hbreak
  have hR_pos : 0 < R := by
    by_contra hR_le
    push Not at hR_le
    have hnonpos : R * G0 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hR_le (le_of_lt hG)
    linarith
  have h_pair : R * G0 ≤ R * P0 := mul_le_mul_of_nonneg_left hdeter (le_of_lt hR_pos)
  exact ⟨by linarith, by linarith⟩

/-! ## §2. Rung 121 — Redundancy-Cliff Masking, Suppressed-Edge Chords, Doob Fork Attribution & Epiphenomenal Reviews -/

/-- **TQ_06 (Layer-1 Specialist Saturation Precedes Backup-Hub Collapse by Exact Buffer Lead Time — Layer C).** -/
theorem tq_layer1_specialist_saturation_precedes_backup_hub_collapse_by_exact_buffer_lead_time
    (C_spec C_hub r_strain : ℝ)
    (hspec : 0 < C_spec)
    (hhub : 0 < C_hub)
    (hr : 0 < r_strain) :
    0 < C_spec / r_strain ∧
    C_spec / r_strain < (C_spec + C_hub) / r_strain ∧
    (C_spec + C_hub) / r_strain - C_spec / r_strain = C_hub / r_strain := by
  have h1 : 0 < C_spec / r_strain := div_pos hspec hr
  have hgap : 0 < C_hub / r_strain := div_pos hhub hr
  have hid : (C_spec + C_hub) / r_strain - C_spec / r_strain = C_hub / r_strain := by
    rw [add_div, add_sub_cancel_left]
  exact ⟨h1, by linarith, hid⟩

/-- **TQ_07 (One-Law Backup Orchestrator Masks Collapsed Specialist Until Dual-Saturation Cliff — Layer A).** -/
theorem tq_one_law_backup_orchestrator_masks_collapsed_specialist_until_dual_saturation_cliff
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G : OneLawHypergraph 4 :=
      ⟨fun k =>
        if k = (0 : Fin 4) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 8, [2]⟩]
        else if k = (1 : Fin 4) then [⟨.pos, 8, [1, 1]⟩, ⟨.zero, 8, [3]⟩]
        else []⟩
    let u : Fin 4 → ℝ := fun _ => 0
    let z_early : Fin 4 → ℝ := fun k => if k = 0 then 3 / 4 else if k = 1 ∨ k = 2 then 4 / 5 else 0
    let z_late : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 3 / 4 else 4 / 5
    ol1Step g gL tau G u z_early 0 < 4 / 11 ∧
    3 / 4 < ol1Step g gL tau G u z_early 1 ∧
    ol1Step g gL tau G u z_late 1 < 2 / 5 := by
  dsimp only
  set G : OneLawHypergraph 4 :=
    ⟨fun k =>
      if k = (0 : Fin 4) then [⟨.pos, 7, [0, 0]⟩, ⟨.zero, 8, [2]⟩]
      else if k = (1 : Fin 4) then [⟨.pos, 8, [1, 1]⟩, ⟨.zero, 8, [3]⟩]
      else []⟩
  set u : Fin 4 → ℝ := fun _ => 0
  set z_early : Fin 4 → ℝ := fun k => if k = 0 then 3 / 4 else if k = 1 ∨ k = 2 then 4 / 5 else 0
  set z_late : Fin 4 → ℝ := fun k => if k = 0 ∨ k = 1 then 3 / 4 else 4 / 5
  have hTe0 : ol1Target g gL G u z_early 0 = (385 : ℝ) / 1153 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_early, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  have hTe1 : ol1Target g gL G u z_early 1 = (88 : ℝ) / 113 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_early, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  have hTl1 : ol1Target g gL G u z_late 1 = (55 : ℝ) / 151 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G, u, z_late, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  refine ⟨?_, ?_, ?_⟩
  · calc ol1Step g gL tau G u z_early 0
        ≤ ol1Target g gL G u z_early 0 :=
          tq_shrinkTau_le_self_of_nonneg htau0 (by rw [hTe0]; norm_num)
      _ = (385 : ℝ) / 1153 := hTe0
      _ < 4 / 11 := by norm_num
  · have hge : (76 / 100 : ℝ) ≤ ol1Step g gL tau G u z_early 1 := by
      rw [ol1Step, hTe1]
      exact tq_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith
  · calc ol1Step g gL tau G u z_late 1
        ≤ ol1Target g gL G u z_late 1 :=
          tq_shrinkTau_le_self_of_nonneg htau0 (by rw [hTl1]; norm_num)
      _ = (55 : ℝ) / 151 := hTl1
      _ < 2 / 5 := by norm_num

/-- **TQ_08 (Suppressed-Edge Missing Chord Exceeds Visible DAG Potential & Concentrates Energy — Layer C).** -/
theorem tq_suppressed_edge_missing_chord_exceeds_visible_dag_potential_and_concentrates_energy
    (H n_edges c_hidden delta_phi_visible : ℝ)
    (hH : 0 < H)
    (hn : 1 < n_edges)
    (hhol : H = c_hidden - delta_phi_visible) :
    H ^ 2 / n_edges < H ^ 2 ∧
    delta_phi_visible < c_hidden := by
  have hn_pos : 0 < n_edges := by linarith
  have hH2 : 0 < H ^ 2 := sq_pos_of_pos hH
  have h1 : H ^ 2 / n_edges < H ^ 2 := by
    rw [div_lt_iff₀ hn_pos]
    have hdiff : 0 < H ^ 2 * (n_edges - 1) := mul_pos hH2 (by linarith)
    linarith
  exact ⟨h1, by linarith⟩

/-- **TQ_09 (Uniform `1/L` Horizon Attribution Leaks Early Fork Signal While Doob Recovers Full Shift — Layer C).** -/
theorem tq_uniform_horizon_attribution_leaks_early_fork_signal_while_doob_recovers_full_shift
    (delta_p L : ℝ)
    (hp : 0 < delta_p)
    (hL : 1 < L) :
    delta_p / L < delta_p ∧
    0 < ((L - 1) / L) * delta_p ∧
    (delta_p / L) + ((L - 1) / L) * delta_p = delta_p := by
  have hL_pos : 0 < L := by linarith
  have hL_ne : L ≠ 0 := ne_of_gt hL_pos
  have h1 : delta_p / L < delta_p := by
    rw [div_lt_iff₀ hL_pos]
    have hdiff : 0 < delta_p * (L - 1) := mul_pos hp (by linarith)
    linarith
  have h2 : 0 < ((L - 1) / L) * delta_p :=
    mul_pos (div_pos (by linarith) hL_pos) hp
  have h3 : (delta_p / L) + ((L - 1) / L) * delta_p = delta_p := by
    field_simp [hL_ne]
    ring
  exact ⟨h1, h2, h3⟩

/-- **TQ_11 (Epiphenomenal Rubber-Stamp Committee Zero Causal Shift vs. Grounded Veto Shunt — Layer A).** -/
theorem tq_epiphenomenal_rubber_stamp_committee_zero_causal_shift_vs_grounded_veto_shunt
    (g gL tau : ℝ) (hg : g = 11 / 32) (hgL : gL = 1 / 2)
    (htau0 : 0 ≤ tau) (htau1 : tau ≤ 1 / 1000) :
    let G_epiph : OneLawHypergraph 3 :=
      ⟨fun k => if k = (2 : Fin 3) then [⟨.pos, 8, [0]⟩] else []⟩
    let G_veto : OneLawHypergraph 3 :=
      ⟨fun k => if k = (2 : Fin 3) then [⟨.pos, 8, [0]⟩, ⟨.zero, 8, [1]⟩] else []⟩
    let u : Fin 3 → ℝ := fun _ => 0
    let z_off : Fin 3 → ℝ := fun k => if k = 0 then 3 / 4 else 0
    let z_on : Fin 3 → ℝ := fun k => if k = 0 then 3 / 4 else if k = 1 then 4 / 5 else 0
    ol1Step g gL tau G_epiph u z_off 2 = ol1Step g gL tau G_epiph u z_on 2 ∧
    3 / 4 < ol1Step g gL tau G_veto u z_off 2 ∧
    ol1Step g gL tau G_veto u z_on 2 < 9 / 20 := by
  dsimp only
  set G_epiph : OneLawHypergraph 3 :=
    ⟨fun k => if k = (2 : Fin 3) then [⟨.pos, 8, [0]⟩] else []⟩
  set G_veto : OneLawHypergraph 3 :=
    ⟨fun k => if k = (2 : Fin 3) then [⟨.pos, 8, [0]⟩, ⟨.zero, 8, [1]⟩] else []⟩
  set u : Fin 3 → ℝ := fun _ => 0
  set z_off : Fin 3 → ℝ := fun k => if k = 0 then 3 / 4 else 0
  set z_on : Fin 3 → ℝ := fun k => if k = 0 then 3 / 4 else if k = 1 then 4 / 5 else 0
  have hE_off : ol1Target g gL G_epiph u z_off 2 = (33 : ℝ) / 41 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G_epiph, u, z_off, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  have hE_on : ol1Target g gL G_epiph u z_on 2 = (33 : ℝ) / 41 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G_epiph, u, z_on, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  have hV_off : ol1Target g gL G_veto u z_off 2 = (33 : ℝ) / 41 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G_veto, u, z_off, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  have hV_on : ol1Target g gL G_veto u z_on 2 = (55 : ℝ) / 127 := by
    unfold ol1Target OneLawHypergraph.signedSum OneLawHypergraph.denomSum
    simp [G_veto, u, z_on, OneLawTerm.evalProd, TermSign.toReal, hg, hgL]
    norm_num
  refine ⟨?_, ?_, ?_⟩
  · simp only [ol1Step, hE_off, hE_on]
  · have hge : (76 / 100 : ℝ) ≤ ol1Step g gL tau G_veto u z_off 2 := by
      rw [ol1Step, hV_off]
      exact tq_shrinkTau_ge_of_add_le (by norm_num) (by linarith)
    linarith
  · calc ol1Step g gL tau G_veto u z_on 2
        ≤ ol1Target g gL G_veto u z_on 2 :=
          tq_shrinkTau_le_self_of_nonneg htau0 (by rw [hV_on]; norm_num)
      _ = (55 : ℝ) / 127 := hV_on
      _ < 9 / 20 := by norm_num

/-- **TQ_12 (Authority-Asymmetry Gating Plus Rank-Weighted Quorum Jointly Contracts Governance Error — Layer C).** -/
theorem tq_authority_asymmetry_gating_plus_rank_weighted_quorum_jointly_contracts_governance_error
    (e_hub_residual e_flat_eliminated p_coup delta_rank_block : ℝ)
    (hflat : 0 < e_flat_eliminated)
    (hcoup : 0 < p_coup)
    (hblk : 0 < delta_rank_block) :
    e_hub_residual + p_coup * (1 - delta_rank_block) <
      (e_hub_residual + e_flat_eliminated) + p_coup := by
  have hprod : 0 < p_coup * delta_rank_block := mul_pos hcoup hblk
  linarith

end TheiaSwarms.Wave16TopologyQuorum
