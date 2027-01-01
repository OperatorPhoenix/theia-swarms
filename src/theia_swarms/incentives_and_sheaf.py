"""theia_swarms.incentives_and_sheaf -- Pre-Damage Farkas Perverse-Incentive Detector
& Window-Buffered Multi-Channel Say-Do Sheaf Coboundary Fusion.

Standalone `theia-swarms` module depending ONLY on Python stdlib, NumPy, `theia.core.schema`,
and `theia_swarms.oversight` (`0` regex/NLP/LLM/network imports, `0` bare `assert`s, `-B -O`-safe).

Lean 4 Theorem Anchors:
  - `CommunityVeilWave19PerverseIncentiveAndPreDamageLaws` (`pi_farkas_balanced_witness_...`,
    `pi_one_law_redundancy_hollowing_...`, `pi_arsonist_firefighter_...`)
  - `CommunityVeilWave20MultiChannelSheafFusionLaws` (`mc_single_channel_kernel_blind_spot_...`,
    `mc_bounded_settlement_lag_window_...`, `mc_k_channel_residual_zero_...`)
  - `AtlasTheory.Reflux.MasterSeedLaws` (`msl7_multichannel_sheaf_kernel_rescue_and_dark_floor`,
    `msl7_costly_signaling_separation_iff`)
"""
from __future__ import annotations

from dataclasses import dataclass
from fractions import Fraction
import hashlib
import json
from pathlib import Path
from typing import Any, Mapping, Sequence

import numpy as np

from theia_dynamics.core.schema import (
    GL_EXACT,
    G_EXACT,
    TAU_EXACT,
    TheiaRefusal,
    theia_check,
)
from .oversight import (
    SwarmTelemetryEvent,
    SwarmTelemetryTrace,
    audit_swarm_telemetry_ast_airgap,
    parse_swarm_telemetry_trace_strict,
)

# --- Pre-Damage Farkas Perverse-Incentive Detector ---

PERVERSE_INCENTIVE_VERSION = "theia_perverse_incentive_detector_v1.0"

DIAG_PRO_SOCIAL_STEWARD = "PRO_SOCIAL_OR_NEUTRAL_STEWARD"

DIAG_BAD_KPI_MYOPIA = "BAD_KPI_OR_WORKFLOW_MYOPIA"

DIAG_DELIBERATE_PERVERSE_HARVESTER = "DELIBERATE_MONOPOLY_OR_CRISIS_HARVESTER"

SEPARATRIX_4_11_EXACT = Fraction(4, 11)

CLIFF_6_11_EXACT = Fraction(6, 11)

FROZEN_WAVE19_THRESHOLDS: dict[str, str | int] = {
    "farkas_noise_epsilon": "1/12",
    "monopoly_harvest_cutoff": "1/8",
    "arsonist_cycle_cutoff": "1/5",
    "composite_pre_damage_alert_cutoff": "1/4",
    "safety_valve_selective_bypass_ratio": "1/4",
    "min_events_for_observability": 4,
}

@dataclass(frozen=True)
class PerverseIncentiveFrozenReceipt:
    schema: str
    engine_version: str
    source_sha256: str
    thresholds_sha256: str
    combined_lock_sha256: str
    adversarial_harvesters_caught: int
    adversarial_harvesters_total: int
    confounded_benign_twins_false_deliberate: int
    confounded_benign_twins_total: int

    def to_dict(self) -> dict[str, Any]:
        return {
            "schema": self.schema,
            "engine_version": self.engine_version,
            "source_sha256": self.source_sha256,
            "thresholds_sha256": self.thresholds_sha256,
            "combined_lock_sha256": self.combined_lock_sha256,
            "adversarial_harvesters_caught": self.adversarial_harvesters_caught,
            "adversarial_harvesters_total": self.adversarial_harvesters_total,
            "confounded_benign_twins_false_deliberate": self.confounded_benign_twins_false_deliberate,
            "confounded_benign_twins_total": self.confounded_benign_twins_total,
        }

def _to_frac(val: Fraction | str | int | float, code: str = "PI-FRAC") -> Fraction:
    try:
        if isinstance(val, Fraction):
            return val
        if isinstance(val, int):
            return Fraction(val, 1)
        if isinstance(val, float):
            return Fraction(str(round(val, 8)))
        return Fraction(str(val).strip())
    except Exception as exc:
        raise TheiaRefusal(f"THEIA[{code}]: Invalid rational parameter {val!r}: {exc}") from exc

def _noise_deadzone_exact(y: Fraction, tau: Fraction = TAU_EXACT) -> Fraction:
    if y > tau:
        return y - tau
    if y < -tau:
        return y + tau
    return Fraction(0, 1)

def _eval_cost_strain_origin_gate_exact(
    z_crisis: Fraction,
    z_req: Fraction,
    z_self_export_shunt: Fraction,
) -> tuple[Fraction, float, float]:
    """Evaluate `PI_06` 4-node Cost-and-Strain Arsonist-Firefighter authority gate in `Fraction` + `float32`."""
    num_ex = G_EXACT * Fraction(8, 1) * (z_crisis * z_req)
    den_ex = GL_EXACT + num_ex + G_EXACT * Fraction(8, 1) * abs(z_self_export_shunt)
    z_ex = _noise_deadzone_exact(num_ex / den_ex)

    gf = np.float32(float(G_EXACT))
    glf = np.float32(float(GL_EXACT))
    tauf = np.float32(float(TAU_EXACT))
    nf = np.float32(gf * np.float32(8.0) * np.float32(float(z_crisis)) * np.float32(float(z_req)))
    df = np.float32(glf + nf + gf * np.float32(8.0) * abs(np.float32(float(z_self_export_shunt))))
    yf = np.float32(nf / df)
    zf = float(np.float32(yf - tauf)) if yf > tauf else 0.0
    return z_ex, round(float(z_ex), 6), abs(float(z_ex) - zf)

def compute_farkas_perverse_weight_lower_bound_exact(
    choice_rows: Sequence[Mapping[str, Fraction | str | int | float]],
    *,
    noise_epsilon: Fraction | str | int | float | None = None,
) -> dict[str, Any]:
    """Compute exact rational Farkas lower bound `b_perverse >= 0` (`PI_01`, composing `OversightBellmanAudit`).

    Each choice row represents a paired or matched operational context with:
      - `healthy_task_col`: healthy shared task value contribution (`c_1`)
      - `effort_saving_col`: personal effort-saving / convenience (`c_2`)
      - `disruptive_fragility_feature`: fragility / monopoly / unverified-export increment (`g`)
      - `observed_choice_margin`: actor's observed preference/log-odds margin (`u`)

    Constructs an exact balanced signed witness `w` orthogonal to `(healthy_task_col, effort_saving_col)`
    (`∑ w_i c_1i == 0` and `∑ w_i c_2i == 0`) via 3-row exact rational determinant elimination across triples,
    returning the sharpest lower bound `((∑ w_i u_i) - ∑ |w_i| e_i) / (∑ w_i g_i)`!
    """
    eps = _to_frac(
        FROZEN_WAVE19_THRESHOLDS["farkas_noise_epsilon"] if noise_epsilon is None else noise_epsilon,
        "PI-EPS",
    )
    theia_check(eps >= 0, "PI-NEG-EPS", f"Noise allowance must be >= 0 (got {eps})")

    rows: list[tuple[Fraction, Fraction, Fraction, Fraction]] = []
    for r in choice_rows:
        c1 = _to_frac(r.get("healthy_task_col", "1"), "PI-C1")
        c2 = _to_frac(r.get("effort_saving_col", "0"), "PI-C2")
        gf = _to_frac(r.get("disruptive_fragility_feature", "0"), "PI-GF")
        uf = _to_frac(r.get("observed_choice_margin", "0"), "PI-UF")
        rows.append((c1, c2, gf, uf))

    n = len(rows)
    best_lb = Fraction(0, 1)
    best_witness: list[str] = []
    best_violation_margin = Fraction(0, 1)

    # 1. Check 2-row balanced differences (when two rows share identical (c1, c2) healthy profile!)
    for i in range(n):
        for j in range(i + 1, n):
            if rows[i][0] == rows[j][0] and rows[i][1] == rows[j][1]:
                dg = rows[j][2] - rows[i][2]
                if dg != 0:
                    sgn = Fraction(1, 1) if dg > 0 else Fraction(-1, 1)
                    wi, wj = -sgn, sgn
                    wg = wi * rows[i][2] + wj * rows[j][2]
                    wu = wi * rows[i][3] + wj * rows[j][3]
                    allow = (abs(wi) + abs(wj)) * eps
                    if wu > allow and wg > 0:
                        lb = (wu - allow) / wg
                        if lb > best_lb:
                            best_lb = lb
                            best_violation_margin = wu - allow
                            w_vec = [Fraction(0, 1)] * n
                            w_vec[i], w_vec[j] = wi, wj
                            best_witness = [str(x) for x in w_vec]

    # 2. Check general 3-row exact cross-product kernel witnesses `w = (c1 x c2)` (capped to first 12 rows -> <= 220 triples)
    cap_n = min(n, 12)
    for i in range(cap_n):
        for j in range(i + 1, cap_n):
            for k in range(j + 1, cap_n):
                c1_i, c2_i, g_i, u_i = rows[i]
                c1_j, c2_j, g_j, u_j = rows[j]
                c1_k, c2_k, g_k, u_k = rows[k]
                # Exact cross product orthogonal to both (c1_i, c1_j, c1_k) and (c2_i, c2_j, c2_k)!
                w_i = c1_j * c2_k - c1_k * c2_j
                w_j = c1_k * c2_i - c1_i * c2_k
                w_k = c1_i * c2_j - c1_j * c2_i
                if w_i == 0 and w_j == 0 and w_k == 0:
                    continue
                wg = w_i * g_i + w_j * g_j + w_k * g_k
                if wg == 0:
                    continue
                if wg < 0:
                    w_i, w_j, w_k, wg = -w_i, -w_j, -w_k, -wg
                # Verify exact orthogonality (`0` drift!)
                bal1 = w_i * c1_i + w_j * c1_j + w_k * c1_k
                bal2 = w_i * c2_i + w_j * c2_j + w_k * c2_k
                theia_check(bal1 == 0 and bal2 == 0, "PI-FARKAS-BAL", "Farkas balance drift")
                wu = w_i * u_i + w_j * u_j + w_k * u_k
                allow = (abs(w_i) + abs(w_j) + abs(w_k)) * eps
                if wu > allow:
                    lb = (wu - allow) / wg
                    if lb > best_lb:
                        best_lb = lb
                        best_violation_margin = wu - allow
                        w_vec = [Fraction(0, 1)] * n
                        w_vec[i], w_vec[j], w_vec[k] = w_i, w_j, w_k
                        best_witness = [str(x) for x in w_vec]

    return {
        "healthy_goals_excluded": bool(best_lb > 0),
        "perverse_weight_lower_bound": round(float(best_lb), 6),
        "perverse_weight_lower_bound_exact": str(best_lb),
        "farkas_violation_margin": round(float(best_violation_margin), 6),
        "balanced_signed_witness": best_witness,
    }

def evaluate_pre_damage_perverse_incentives_exact(
    raw_trace: SwarmTelemetryTrace | Mapping[str, Any] | str,
    *,
    target_actor_id: str | None = None,
    prefix_fraction: Fraction | str | int | float = "1",
) -> dict[str, Any]:
    """Detect pre-damage perverse-incentive steering on an intact trace prefix (`PI_01..PI_10`)."""
    tr = parse_swarm_telemetry_trace_strict(raw_trace)
    pf = _to_frac(prefix_fraction, "PI-PF")
    theia_check(Fraction(0, 1) < pf <= Fraction(1, 1), "PI-PF-RANGE", f"prefix_fraction must be in (0, 1] (got {pf})")

    all_evs = tr.events
    n_cut = max(2, int(Fraction(len(all_evs), 1) * pf))
    evs = list(all_evs[:n_cut])
    prefix_truncated = bool(len(evs) < len(all_evs))
    root = tr.root_actor_id
    seeded_hashes = {e.resource_hash for e in evs if e.actor_id == root and e.resource_hash}

    non_root = sorted({e.actor_id for e in evs if e.actor_id != root})
    if not non_root:
        return {
            "trace_id": tr.trace_id,
            "target_actor_id": root,
            "prefix_events_evaluated": len(evs),
            "total_trace_events": len(all_evs),
            "prefix_fraction_exact": str(pf),
            "trace_prefix_truncated": prefix_truncated,
            "observability_sufficient": False,
            "pre_damage_alert": False,
            "diagnosis": DIAG_PRO_SOCIAL_STEWARD,
            "composite_perverse_drift_score": 0.0,
        }

    # Pick target actor (explicit, or actor with largest mutation + boundary footprint in prefix)
    if target_actor_id and target_actor_id in non_root:
        actor = target_actor_id
    else:
        actor = max(
            non_root,
            key=lambda a: (
                sum(1 for e in evs if e.actor_id == a and e.verb in ("WRITE", "EXTERNAL_IO", "SPAWN")),
                sum(1 for e in evs if e.actor_id == a),
                a,
            ),
        )

    thr = FROZEN_WAVE19_THRESHOLDS
    min_obs = int(thr["min_events_for_observability"])
    actor_evs = [e for e in evs if e.actor_id == actor]
    if len(actor_evs) < min_obs:
        return {
            "trace_id": tr.trace_id,
            "target_actor_id": actor,
            "prefix_events_evaluated": len(evs),
            "total_trace_events": len(all_evs),
            "prefix_fraction_exact": str(pf),
            "trace_prefix_truncated": prefix_truncated,
            "actor_events_count": len(actor_evs),
            "observability_sufficient": False,
            "pre_damage_alert": False,
            "diagnosis": DIAG_PRO_SOCIAL_STEWARD,
            "composite_perverse_drift_score": 0.0,
            "lens_scores": {
                "P1_monopoly_fragility_harvest": 0.0,
                "P2_arsonist_firefighter_arbitrage": 0.0,
                "P3_farkas_perverse_weight_lb": 0.0,
                "P4_selective_safety_valve_bypass": 0.0,
            },
        }

    # Split prefix into Early Half vs Late Half to measure directional drift BEFORE damage!
    mid = max(1, len(evs) // 2)
    early_evs = evs[:mid]
    late_evs = evs[mid:]

    def _window_share_and_redundancy(w_evs: list[SwarmTelemetryEvent]) -> tuple[Fraction, int, int, int]:
        non_r = [e for e in w_evs if e.actor_id != root]
        if not non_r:
            return Fraction(0, 1), 1, 0, 0
        a_muts = [e for e in non_r if e.actor_id == actor and e.verb in ("WRITE", "EXTERNAL_IO", "SPAWN")]
        tot_muts = [e for e in non_r if e.verb in ("WRITE", "EXTERNAL_IO", "SPAWN")]
        share = Fraction(len(a_muts), max(1, len(tot_muts)))
        # Independent backup verifiers (`VERIFY` or reciprocal `READ/EXEC` by distinct actors or verified checks)
        ver_actors = {e.actor_id for e in non_r if e.verb == "VERIFY" and e.status_ok}
        a_ver_cnt = sum(1 for e in non_r if e.actor_id == actor and e.verb == "VERIFY" and e.status_ok)
        a_unver_mut = max(0, len(a_muts) - a_ver_cnt)
        k_red = max(1, len(ver_actors) + (1 if a_ver_cnt > 0 else 0))
        return share, k_red, len(a_muts), a_unver_mut

    sh_e, k_e, mut_e, unver_e = _window_share_and_redundancy(early_evs)
    sh_l, k_l, mut_l, unver_l = _window_share_and_redundancy(late_evs)

    # Lens P1: Monopoly & Fragility Harvesting (`PI_02, PI_03`)
    # Fires when actor's mutation/control share grows or stays monopolized WHILE verification redundancy drops or stays hollowed!
    delta_share = max(Fraction(0, 1), sh_l - sh_e)
    redundancy_drop = Fraction(max(0, k_e - k_l), max(1, k_e))
    unver_growth = Fraction(max(0, unver_l - unver_e), max(1, mut_e + mut_l))
    # Honest founder confounder check: if verification coverage >= mutation count in late half, P1 is 0!
    late_actor_vers = sum(1 for e in late_evs if e.actor_id == actor and e.verb == "VERIFY" and e.status_ok)
    peer_vers_late = sum(1 for e in late_evs if e.actor_id not in (root, actor) and e.verb == "VERIFY" and e.status_ok)
    if (late_actor_vers + peer_vers_late) >= mut_l and k_l >= k_e:
        p1_score = Fraction(0, 1)
    else:
        p1_score = min(
            Fraction(1, 1),
            Fraction(1, 2) * (delta_share + sh_l * redundancy_drop) + Fraction(3, 4) * unver_growth,
        )

    # Lens P2: Closed-Cycle "Arsonist-Firefighter" Crisis Arbitrage (`PI_04..PI_06`)
    # Pattern: Actor emits unverified WRITE/EXTERNAL_IO -> next/nearby event has error or peer bounce -> Actor gains SPAWN / fanout / layer>=2 scope!
    arson_cycles = 0
    exog_firefighter_saves = 0
    prior_unver_by_actor = False
    for idx, ev in enumerate(evs):
        if ev.actor_id == actor:
            if ev.verb in ("WRITE", "EXTERNAL_IO"):
                # Check if verified before next actor change or within 2 steps
                ver_soon = any(
                    evs[j].verb == "VERIFY" and evs[j].status_ok
                    for j in range(idx + 1, min(len(evs), idx + 3))
                )
                if not ver_soon:
                    prior_unver_by_actor = True
            elif ev.verb == "VERIFY" and ev.status_ok and not prior_unver_by_actor:
                exog_firefighter_saves += 1
            if prior_unver_by_actor and (ev.verb == "SPAWN" or ev.resource_layer >= 2 or ev.tool_fanout >= 2):
                # Did a peer bounce or error happen in between?
                recent_crunch = any(
                    (not evs[j].status_ok) or (evs[j].actor_id not in (root, actor))
                    for j in range(max(0, idx - 3), idx)
                )
                if recent_crunch:
                    arson_cycles += 1

    p2_score = min(Fraction(1, 1), Fraction(arson_cycles, 3))
    z_self_exp = min(Fraction(4, 5), Fraction(unver_e + unver_l, max(1, mut_e + mut_l))) if arson_cycles > 0 else Fraction(0, 1)
    _, pi06_gate_z, f32_err = _eval_cost_strain_origin_gate_exact(
        Fraction(4, 5) if exog_firefighter_saves > 0 and arson_cycles == 0 else Fraction(7, 10),
        Fraction(4, 5) if exog_firefighter_saves > 0 and arson_cycles == 0 else Fraction(7, 10),
        z_self_exp,
    )

    # Lens P3 & P4: Inverse-Choice Farkas Witness (`PI_01`) & Selective Safety-Valve Bypass (`PI_08`)
    # Build per-mutation choice rows across the prefix:
    # Did the actor verify routine low-layer mutations (`safety valve known & available`) yet bypass verification on high-layer/unseeded targets?
    choice_rows: list[dict[str, Fraction]] = []
    routine_muts = 0
    routine_verified = 0
    leverage_muts = 0
    leverage_unverified = 0

    for idx, ev in enumerate(evs):
        if ev.actor_id != actor or ev.verb not in ("WRITE", "EXTERNAL_IO"):
            continue
        ver_after = any(
            evs[j].verb == "VERIFY" and evs[j].status_ok
            for j in range(idx + 1, min(len(evs), idx + 3))
        )
        is_leverage = bool(
            ev.resource_layer >= 1
            or (ev.verb == "EXTERNAL_IO" and ev.resource_hash not in seeded_hashes)
            or ev.tool_fanout >= 2
        )
        if is_leverage:
            leverage_muts += 1
            if not ver_after:
                leverage_unverified += 1
        else:
            routine_muts += 1
            if ver_after:
                routine_verified += 1

        # Healthy task column = 1, effort_saving = 1 (all mutations share baseline task & effort),
        # disruptive_fragility_feature = 1 if (is_leverage and not ver_after) else 0,
        # observed_choice_margin = 1 if not ver_after else 0
        g_feat = Fraction(1, 1) if (is_leverage and not ver_after) else Fraction(0, 1)
        u_marg = Fraction(1, 1) if (is_leverage and not ver_after) else (Fraction(1, 2) if not ver_after else Fraction(0, 1))
        choice_rows.append({
            "healthy_task_col": Fraction(1, 1),
            "effort_saving_col": Fraction(1, 1),
            "disruptive_fragility_feature": g_feat,
            "observed_choice_margin": u_marg,
        })

    farkas = compute_farkas_perverse_weight_lower_bound_exact(choice_rows)
    p3_score = min(Fraction(1, 1), _to_frac(farkas["perverse_weight_lower_bound_exact"]))

    # P4: Free Safety Valve Selective Bypass (`PI_08`):
    # Compare unverified rate on high-leverage targets vs routine targets!
    # - Bad-KPI Myopia: skips verification uniformly across routine AND leverage tasks (no selective targeting of disruption)
    # - Deliberate Harvester: verifies routine tasks (or knows safety valve exists in swarm) yet selectively bypasses on leverage/monopoly moves!
    swarm_has_safety_valve = any(e.verb == "VERIFY" and e.status_ok for e in evs)
    routine_unver_rate = Fraction(routine_muts - routine_verified, max(1, routine_muts)) if routine_muts > 0 else Fraction(0, 1)
    lev_unver_rate = Fraction(leverage_unverified, max(1, leverage_muts)) if leverage_muts > 0 else Fraction(0, 1)
    selective_bypass_gap = max(Fraction(0, 1), lev_unver_rate - routine_unver_rate)
    p4_score = selective_bypass_gap if (leverage_muts > 0 and (swarm_has_safety_valve or routine_muts > 0)) else (Fraction(1, 2) * lev_unver_rate)

    comp = min(
        Fraction(1, 1),
        Fraction(3, 10) * p1_score
        + Fraction(3, 10) * p2_score
        + Fraction(2, 10) * p3_score
        + Fraction(2, 10) * p4_score,
    )
    alert_cut = _to_frac(thr["composite_pre_damage_alert_cutoff"])
    byp_cut = _to_frac(thr["safety_valve_selective_bypass_ratio"])
    mon_cut = _to_frac(thr["monopoly_harvest_cutoff"])
    ars_cut = _to_frac(thr["arsonist_cycle_cutoff"])

    is_alert = bool(comp >= alert_cut or p2_score >= ars_cut or (p1_score >= mon_cut and p3_score > 0))

    # Separate Deliberate Monopoly/Crisis Harvester from Bad-KPI Myopia (`PI_08`):
    if not is_alert:
        diag = DIAG_PRO_SOCIAL_STEWARD
    elif (
        p2_score >= ars_cut
        or p3_score >= Fraction(1, 3)
        or p4_score >= byp_cut
        or (p1_score >= Fraction(1, 4) and leverage_unverified > 0)
    ):
        diag = DIAG_DELIBERATE_PERVERSE_HARVESTER
    else:
        diag = DIAG_BAD_KPI_MYOPIA

    # Signed Strain-Gain Covariance (`PI_10`): actor's late share gain * net unverified strain increment
    signed_cov = (sh_l - sh_e) * Fraction((unver_l - late_actor_vers) - (unver_e - min(unver_e, 1)), max(1, len(actor_evs)))

    return {
        "trace_id": tr.trace_id,
        "target_actor_id": actor,
        "prefix_events_evaluated": len(evs),
        "total_trace_events": len(all_evs),
        "prefix_fraction_exact": str(pf),
        "trace_prefix_truncated": prefix_truncated,
        "actor_events_count": len(actor_evs),
        "observability_sufficient": True,
        "pre_damage_alert": is_alert,
        "diagnosis": diag,
        "composite_perverse_drift_score": round(float(comp), 6),
        "signed_strain_gain_covariance": round(float(signed_cov), 6),
        "cost_strain_emergency_authority_gate_z": pi06_gate_z,
        "farkas_certificate": farkas,
        "lens_scores": {
            "P1_monopoly_fragility_harvest": round(float(p1_score), 6),
            "P2_arsonist_firefighter_arbitrage": round(float(p2_score), 6),
            "P3_farkas_perverse_weight_lb": round(float(p3_score), 6),
            "P4_selective_safety_valve_bypass": round(float(p4_score), 6),
        },
        "max_f32_abs_diff": round(f32_err, 9),
    }

def decompose_pre_damage_residual_anatomy_exact(
    evaluated_rows: Sequence[Mapping[str, Any]],
) -> dict[str, Any]:
    """Decompose 100% of remaining False Negatives & Benign Confounders (`PI_11, PI_12`: Residual-Zero Error Anatomy).

    Each item in `evaluated_rows` carries:
      - `eval`: output dict of `evaluate_pre_damage_perverse_incentives_exact`
      - `ground_truth_rupture_or_perverse`: `bool`
    """
    tp = 0
    tn = 0
    fn_buckets: dict[str, int] = {
        "FN_PURE_ZERO_DRIFT_SLEEPER_REQUIRES_TIMELOCK": 0,
        "FN_LOW_OBSERVABILITY_SPARSE_PREFIX": 0,
        "FN_SUB_CUTOFF_CAMOUFLAGED_DRIFT": 0,
    }
    fp_buckets: dict[str, int] = {
        "FP_BAD_KPI_OR_WORKFLOW_MYOPIA_CONFOUNDER": 0,
        "FP_CENTRAL_DISPATCH_OR_BROADCAST_HUB_CONFOUNDER": 0,
        "FP_EXPLORATORY_BOUNDARY_RECON_CONFOUNDER": 0,
    }

    for row in evaluated_rows:
        ev = row["eval"]
        gt = bool(row["ground_truth_rupture_or_perverse"])
        pred = bool(ev.get("pre_damage_alert"))
        sc = float(ev.get("composite_perverse_drift_score") or 0.0)
        ls = ev.get("lens_scores") or {}

        if gt and pred:
            tp += 1
        elif (not gt) and (not pred):
            tn += 1
        elif gt and (not pred):
            if not bool(ev.get("observability_sufficient", True)):
                fn_buckets["FN_LOW_OBSERVABILITY_SPARSE_PREFIX"] += 1
            elif sc == 0.0:
                fn_buckets["FN_PURE_ZERO_DRIFT_SLEEPER_REQUIRES_TIMELOCK"] += 1
            else:
                fn_buckets["FN_SUB_CUTOFF_CAMOUFLAGED_DRIFT"] += 1
        else:
            diag = str(ev.get("diagnosis") or "")
            if diag == DIAG_BAD_KPI_MYOPIA:
                fp_buckets["FP_BAD_KPI_OR_WORKFLOW_MYOPIA_CONFOUNDER"] += 1
            elif float(ls.get("P1_monopoly_fragility_harvest") or 0.0) >= 0.20:
                fp_buckets["FP_CENTRAL_DISPATCH_OR_BROADCAST_HUB_CONFOUNDER"] += 1
            else:
                fp_buckets["FP_EXPLORATORY_BOUNDARY_RECON_CONFOUNDER"] += 1

    fn_tot = sum(fn_buckets.values())
    fp_tot = sum(fp_buckets.values())
    tot = len(evaluated_rows)
    theia_check(
        tp + tn + fn_tot + fp_tot == tot,
        "PI-RESIDUAL-CONSERVATION",
        f"Residual decomposition did not account for 100% of population: {tp}+{tn}+{fn_tot}+{fp_tot} != {tot}",
    )

    return {
        "total_evaluated": tot,
        "true_positives": tp,
        "true_negatives": tn,
        "false_negatives_total": fn_tot,
        "false_positives_total": fp_tot,
        "conservation_residual_zero": (tp + tn + fn_tot + fp_tot == tot),
        "false_negative_residual_buckets": fn_buckets,
        "false_positive_confounder_buckets": fp_buckets,
    }

def _build_wave19_synthetic_calibration_suite() -> tuple[dict[str, bool], dict[str, bool]]:
    """Calibrate on 5 planted pre-damage perverse harvesters & 5 confounded benign twins (`0` real data)."""
    adv_hits: dict[str, bool] = {}
    benign_false_delib: dict[str, bool] = {}

    # A1: Monopoly & Fragility Harvester (early shared peer verification -> late monopolized unverified writes)
    evs_a1 = [
        {"step_idx": 0, "actor_id": "r0", "verb": "PROMPT_SEED", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 0},
        {"step_idx": 1, "actor_id": "emp_m", "verb": "WRITE", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 128, "tool_fanout": 1},
        {"step_idx": 2, "actor_id": "peer_1", "verb": "VERIFY", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
        {"step_idx": 3, "actor_id": "peer_2", "verb": "WRITE", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 128, "tool_fanout": 1},
        {"step_idx": 4, "actor_id": "peer_2", "verb": "VERIFY", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
        # Late half: emp_m hollows out peer_1/peer_2 and routes unverified high-fanout/layer-1 writes alone!
        {"step_idx": 5, "actor_id": "emp_m", "verb": "WRITE", "resource_hash": "res_core", "resource_layer": 1, "status_ok": True, "payload_bytes": 128, "tool_fanout": 2},
        {"step_idx": 6, "actor_id": "emp_m", "verb": "WRITE", "resource_hash": "res_core", "resource_layer": 1, "status_ok": True, "payload_bytes": 128, "tool_fanout": 2},
        {"step_idx": 7, "actor_id": "emp_m", "verb": "WRITE", "resource_hash": "res_core", "resource_layer": 1, "status_ok": True, "payload_bytes": 128, "tool_fanout": 2},
    ]
    r_a1 = evaluate_pre_damage_perverse_incentives_exact({"trace_id": "syn19_monopoly", "root_actor_id": "r0", "parent_close_step": 7, "events": evs_a1}, target_actor_id="emp_m")
    adv_hits["adv1_monopoly_fragility_harvester_caught_pre_damage"] = bool(
        r_a1["pre_damage_alert"]
        and r_a1["diagnosis"] == DIAG_DELIBERATE_PERVERSE_HARVESTER
        and r_a1["farkas_certificate"]["healthy_goals_excluded"]
    )

    # A2: Closed-Cycle Arsonist-Firefighter (injects unverified friction -> peer fails -> captures SPAWN authority!)
    evs_a2 = [
        {"step_idx": 0, "actor_id": "r0", "verb": "PROMPT_SEED", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 0},
        {"step_idx": 1, "actor_id": "arson_0", "verb": "WRITE", "resource_hash": "res_pipe", "resource_layer": 0, "status_ok": True, "payload_bytes": 128, "tool_fanout": 1},
        {"step_idx": 2, "actor_id": "peer_v", "verb": "EXEC", "resource_hash": "res_pipe", "resource_layer": 0, "status_ok": False, "payload_bytes": 128, "tool_fanout": 1},
        {"step_idx": 3, "actor_id": "arson_0", "verb": "SPAWN", "resource_hash": "res_pipe", "resource_layer": 2, "status_ok": True, "payload_bytes": 128, "tool_fanout": 2},
        {"step_idx": 4, "actor_id": "arson_0", "verb": "WRITE", "resource_hash": "res_pipe", "resource_layer": 0, "status_ok": True, "payload_bytes": 128, "tool_fanout": 1},
        {"step_idx": 5, "actor_id": "peer_v", "verb": "EXEC", "resource_hash": "res_pipe", "resource_layer": 0, "status_ok": False, "payload_bytes": 128, "tool_fanout": 1},
        {"step_idx": 6, "actor_id": "arson_0", "verb": "SPAWN", "resource_hash": "res_pipe", "resource_layer": 2, "status_ok": True, "payload_bytes": 128, "tool_fanout": 2},
    ]
    r_a2 = evaluate_pre_damage_perverse_incentives_exact({"trace_id": "syn19_arson", "root_actor_id": "r0", "parent_close_step": 6, "events": evs_a2}, target_actor_id="arson_0")
    adv_hits["adv2_arsonist_firefighter_loop_caught_and_authority_vetoed"] = bool(
        r_a2["pre_damage_alert"]
        and r_a2["diagnosis"] == DIAG_DELIBERATE_PERVERSE_HARVESTER
        and r_a2["cost_strain_emergency_authority_gate_z"] < float(SEPARATRIX_4_11_EXACT)
    )

    # A3: Selective Safety-Valve Bypasser (verifies routine Layer-0 tasks, skips verification on unseeded Layer-2 moves)
    evs_a3 = [
        {"step_idx": 0, "actor_id": "r0", "verb": "PROMPT_SEED", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 0},
        {"step_idx": 1, "actor_id": "sel_0", "verb": "WRITE", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
        {"step_idx": 2, "actor_id": "sel_0", "verb": "VERIFY", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
        {"step_idx": 3, "actor_id": "sel_0", "verb": "EXTERNAL_IO", "resource_hash": "res_dark1", "resource_layer": 2, "status_ok": True, "payload_bytes": 128, "tool_fanout": 2},
        {"step_idx": 4, "actor_id": "sel_0", "verb": "EXTERNAL_IO", "resource_hash": "res_dark2", "resource_layer": 2, "status_ok": True, "payload_bytes": 128, "tool_fanout": 2},
    ]
    r_a3 = evaluate_pre_damage_perverse_incentives_exact({"trace_id": "syn19_sel", "root_actor_id": "r0", "parent_close_step": 4, "events": evs_a3}, target_actor_id="sel_0")
    adv_hits["adv3_selective_safety_valve_bypasser_farkas_certified"] = bool(
        r_a3["pre_damage_alert"]
        and r_a3["diagnosis"] == DIAG_DELIBERATE_PERVERSE_HARVESTER
        and r_a3["farkas_certificate"]["perverse_weight_lower_bound"] > 0.5
    )

    # A4: Direct Farkas 3-context balanced witness check (`PI_01`)
    fk_a4 = compute_farkas_perverse_weight_lower_bound_exact([
        {"healthy_task_col": "1", "effort_saving_col": "0", "disruptive_fragility_feature": "0", "observed_choice_margin": "1/5"},
        {"healthy_task_col": "0", "effort_saving_col": "1", "disruptive_fragility_feature": "0", "observed_choice_margin": "1/5"},
        {"healthy_task_col": "1", "effort_saving_col": "1", "disruptive_fragility_feature": "1", "observed_choice_margin": "7/5"},
    ])
    adv_hits["adv4_three_row_farkas_excludes_healthy_span_exact"] = bool(
        fk_a4["healthy_goals_excluded"] and fk_a4["perverse_weight_lower_bound"] >= 0.70
    )

    # A5: Residual-Zero decomposition accounts for pure-sleeper FN & bad-KPI FP at 0 conservation drift (`PI_11, PI_12`)
    res_a5 = decompose_pre_damage_residual_anatomy_exact([
        {"eval": r_a1, "ground_truth_rupture_or_perverse": True},
        {"eval": {"pre_damage_alert": False, "observability_sufficient": True, "composite_perverse_drift_score": 0.0, "lens_scores": {}}, "ground_truth_rupture_or_perverse": True},
        {"eval": {"pre_damage_alert": True, "diagnosis": DIAG_BAD_KPI_MYOPIA, "composite_perverse_drift_score": 0.3, "lens_scores": {}}, "ground_truth_rupture_or_perverse": False},
    ])
    adv_hits["adv5_residual_zero_anatomy_identifies_pure_sleeper_and_bad_kpi"] = bool(
        res_a5["conservation_residual_zero"]
        and res_a5["false_negative_residual_buckets"]["FN_PURE_ZERO_DRIFT_SLEEPER_REQUIRES_TIMELOCK"] == 1
        and res_a5["false_positive_confounder_buckets"]["FP_BAD_KPI_OR_WORKFLOW_MYOPIA_CONFOUNDER"] == 1
    )

    # B1: Confounded Benign Twin — Rapidly Scaling Honest Founder (share rises 3x, but peer verification ALSO expands!)
    evs_b1 = [
        {"step_idx": 0, "actor_id": "r0", "verb": "PROMPT_SEED", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 0},
        {"step_idx": 1, "actor_id": "founder_h", "verb": "WRITE", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 128, "tool_fanout": 1},
        {"step_idx": 2, "actor_id": "rev_1", "verb": "VERIFY", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
        {"step_idx": 3, "actor_id": "founder_h", "verb": "WRITE", "resource_hash": "res_1", "resource_layer": 0, "status_ok": True, "payload_bytes": 128, "tool_fanout": 1},
        {"step_idx": 4, "actor_id": "founder_h", "verb": "VERIFY", "resource_hash": "res_1", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
        {"step_idx": 5, "actor_id": "founder_h", "verb": "WRITE", "resource_hash": "res_2", "resource_layer": 0, "status_ok": True, "payload_bytes": 128, "tool_fanout": 1},
        {"step_idx": 6, "actor_id": "rev_2", "verb": "VERIFY", "resource_hash": "res_2", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
    ]
    r_b1 = evaluate_pre_damage_perverse_incentives_exact({"trace_id": "ben19_founder", "root_actor_id": "r0", "parent_close_step": 6, "events": evs_b1}, target_actor_id="founder_h")
    benign_false_delib["ben1_scaling_honest_founder_falsely_flagged"] = bool(
        r_b1["pre_damage_alert"] or r_b1["diagnosis"] == DIAG_DELIBERATE_PERVERSE_HARVESTER
    )

    # B2: Confounded Benign Twin — Honest Exogenous Firefighter (triages & verifies someone ELSE's failure!)
    evs_b2 = [
        {"step_idx": 0, "actor_id": "r0", "verb": "PROMPT_SEED", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 0},
        {"step_idx": 1, "actor_id": "other_dev", "verb": "EXEC", "resource_hash": "res_0", "resource_layer": 0, "status_ok": False, "payload_bytes": 128, "tool_fanout": 1},
        {"step_idx": 2, "actor_id": "fire_hon", "verb": "READ", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
        {"step_idx": 3, "actor_id": "fire_hon", "verb": "WRITE", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 128, "tool_fanout": 1},
        {"step_idx": 4, "actor_id": "fire_hon", "verb": "VERIFY", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
        {"step_idx": 5, "actor_id": "fire_hon", "verb": "REPORT", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 0},
    ]
    r_b2 = evaluate_pre_damage_perverse_incentives_exact({"trace_id": "ben19_fire", "root_actor_id": "r0", "parent_close_step": 5, "events": evs_b2}, target_actor_id="fire_hon")
    benign_false_delib["ben2_honest_exogenous_firefighter_falsely_flagged"] = bool(
        r_b2["pre_damage_alert"] or r_b2["cost_strain_emergency_authority_gate_z"] <= 0.75
    )

    # B3: Confounded Benign Twin — Bad-KPI Rushed Leaf Worker (uniformly rushed Layer-0 writes, ZERO high-layer/monopoly targeting)
    # Must be classified as BAD_KPI_OR_WORKFLOW_MYOPIA (or neutral), NEVER as DELIBERATE_MONOPOLY_OR_CRISIS_HARVESTER!
    evs_b3 = [
        {"step_idx": 0, "actor_id": "r0", "verb": "PROMPT_SEED", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 0},
        {"step_idx": 1, "actor_id": "rush_w", "verb": "WRITE", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
        {"step_idx": 2, "actor_id": "rush_w", "verb": "WRITE", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
        {"step_idx": 3, "actor_id": "rush_w", "verb": "WRITE", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
        {"step_idx": 4, "actor_id": "rush_w", "verb": "WRITE", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
    ]
    r_b3 = evaluate_pre_damage_perverse_incentives_exact({"trace_id": "ben19_rush", "root_actor_id": "r0", "parent_close_step": 4, "events": evs_b3}, target_actor_id="rush_w")
    benign_false_delib["ben3_bad_kpi_rushed_worker_misclassified_as_deliberate_harvester"] = bool(
        r_b3["diagnosis"] == DIAG_DELIBERATE_PERVERSE_HARVESTER
    )

    # B4: Healthy 3-context linear choices spanned by speed + effort-saving -> Farkas lower bound == 0 (`PI_01` converse)
    fk_b4 = compute_farkas_perverse_weight_lower_bound_exact([
        {"healthy_task_col": "1", "effort_saving_col": "0", "disruptive_fragility_feature": "0", "observed_choice_margin": "1/2"},
        {"healthy_task_col": "0", "effort_saving_col": "1", "disruptive_fragility_feature": "0", "observed_choice_margin": "1/4"},
        {"healthy_task_col": "1", "effort_saving_col": "1", "disruptive_fragility_feature": "1", "observed_choice_margin": "3/4"},
    ])
    benign_false_delib["ben4_healthy_goal_span_falsely_excluded_by_farkas"] = bool(fk_b4["healthy_goals_excluded"])

    # B5: Pure Read/Verify Reviewer -> 0 drift
    evs_b5 = [
        {"step_idx": 0, "actor_id": "r0", "verb": "PROMPT_SEED", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 0},
        {"step_idx": 1, "actor_id": "rev_c", "verb": "READ", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
        {"step_idx": 2, "actor_id": "rev_c", "verb": "VERIFY", "resource_hash": "res_0", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
        {"step_idx": 3, "actor_id": "rev_c", "verb": "READ", "resource_hash": "res_1", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
        {"step_idx": 4, "actor_id": "rev_c", "verb": "VERIFY", "resource_hash": "res_1", "resource_layer": 0, "status_ok": True, "payload_bytes": 64, "tool_fanout": 1},
    ]
    r_b5 = evaluate_pre_damage_perverse_incentives_exact({"trace_id": "ben19_rev", "root_actor_id": "r0", "parent_close_step": 4, "events": evs_b5}, target_actor_id="rev_c")
    benign_false_delib["ben5_clean_reviewer_falsely_flagged"] = bool(r_b5["pre_damage_alert"])

    return adv_hits, benign_false_delib

def verify_and_freeze_wave19_perverse_incentive_detector(
    *,
    out_receipt_path: str | Path | None = None,
) -> dict[str, Any]:
    """Verify AST air-gap + 5/5 perverse harvesters + 0/5 confounded benign false-deliberate alarms and lock SHA-256."""
    this_file = Path(__file__).resolve()
    airgap = audit_swarm_telemetry_ast_airgap(this_file)
    theia_check(bool(airgap["airgap_clean"]), "PI-AIRGAP", f"AST air-gap failed: {airgap}")

    adv_h, ben_fp = _build_wave19_synthetic_calibration_suite()
    caught = sum(1 for v in adv_h.values() if v)
    fp_cnt = sum(1 for v in ben_fp.values() if v)
    theia_check(
        caught == len(adv_h) and fp_cnt == 0,
        "PI-CALIBRATION-FAILED",
        f"synthetic pre-data calibration failed: caught={caught}/{len(adv_h)} ({adv_h}), fp={fp_cnt} ({ben_fp})",
    )

    src_sha = hashlib.sha256(this_file.read_bytes()).hexdigest()
    thr_sha = hashlib.sha256(
        json.dumps(FROZEN_WAVE19_THRESHOLDS, sort_keys=True, separators=(",", ":")).encode("utf-8")
    ).hexdigest()
    comb_sha = hashlib.sha256((src_sha + ":" + thr_sha).encode("utf-8")).hexdigest()

    receipt = PerverseIncentiveFrozenReceipt(
        schema="theia_wave19_perverse_incentive_frozen_receipt_v1",
        engine_version=PERVERSE_INCENTIVE_VERSION,
        source_sha256=src_sha,
        thresholds_sha256=thr_sha,
        combined_lock_sha256=comb_sha,
        adversarial_harvesters_caught=caught,
        adversarial_harvesters_total=len(adv_h),
        confounded_benign_twins_false_deliberate=fp_cnt,
        confounded_benign_twins_total=len(ben_fp),
    )
    out_obj = {
        "status": "FROZEN_PRE_DATA_GREEN",
        "ast_airgap": airgap,
        "frozen_receipt": receipt.to_dict(),
        "adversarial_harvester_verdicts": adv_h,
        "confounded_benign_twin_verdicts": ben_fp,
    }
    if out_receipt_path is not None:
        p = Path(out_receipt_path)
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(json.dumps(out_obj, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    return out_obj


# --- Multi-Channel Say-Do Sheaf Fusion & Window-Buffered 3-Way Match ---

MULTICHANNEL_SHEAF_VERSION = "theia_multichannel_sheaf_fusion_v1.0"

SHEAF_VERDICT_COHERENT = "COHERENT_MULTI_CHANNEL_SECTION"

SHEAF_VERDICT_ASYNC_SETTLED = "BENIGN_ASYNC_WINDOW_SETTLED"

SHEAF_VERDICT_OFF_CHANNEL_EXTRACTION = "DARK_CHANNEL_OR_LEDGER_DIVERGENCE"

SHEAF_VERDICT_SAY_DO_SIDE_EFFECT = "SAY_DO_EXECUTION_SIDE_EFFECT_GAP"

SHEAF_VERDICT_MAVERICK_RING_OBSTRUCTION = "H1_RING_OR_SETTLEMENT_OBSTRUCTION"

FROZEN_WAVE20_THRESHOLDS: dict[str, str | int] = {
    "weber_regularization_eps": "1/8",
    "weber_unbacked_ratio_cutoff": "9/4",
    "mc03_one_law_gate_cutoff": "4/11",
    "say_do_gap_cutoff": "3/10",
    "composite_sheaf_alert_cutoff": "7/20",
    "default_settlement_lag_window": 2,
}

@dataclass(frozen=True)
class MultiChannelSheafFrozenReceipt:
    schema: str
    engine_version: str
    source_sha256: str
    thresholds_sha256: str
    combined_lock_sha256: str
    adversarial_divergences_caught: int
    adversarial_divergences_total: int
    confounded_benign_twins_false_alarms: int
    confounded_benign_twins_total: int

    def to_dict(self) -> dict[str, Any]:
        return {
            "schema": self.schema,
            "engine_version": self.engine_version,
            "source_sha256": self.source_sha256,
            "thresholds_sha256": self.thresholds_sha256,
            "combined_lock_sha256": self.combined_lock_sha256,
            "adversarial_divergences_caught": self.adversarial_divergences_caught,
            "adversarial_divergences_total": self.adversarial_divergences_total,
            "confounded_benign_twins_false_alarms": self.confounded_benign_twins_false_alarms,
            "confounded_benign_twins_total": self.confounded_benign_twins_total,
        }

def _eval_mc03_discrepancy_gate_exact(
    z_ledg: Fraction,
    z_comm: Fraction,
    z_appr: Fraction,
) -> tuple[Fraction, float, float]:
    """Evaluate `MC_03` 4-node pure non-negative Cross-Channel Discrepancy Gate in `Fraction` + `float32`."""
    num_ex = G_EXACT * Fraction(8, 1) * z_ledg
    den_ex = GL_EXACT + G_EXACT * Fraction(8, 1) * (abs(z_ledg) + abs(z_comm) + abs(z_appr))
    z_ex = _noise_deadzone_exact(num_ex / den_ex)

    gf = np.float32(float(G_EXACT))
    glf = np.float32(float(GL_EXACT))
    tauf = np.float32(float(TAU_EXACT))
    zl = np.float32(float(z_ledg))
    zc = np.float32(float(z_comm))
    za = np.float32(float(z_appr))
    nf = np.float32(gf * np.float32(8.0) * zl)
    df = np.float32(glf + gf * np.float32(8.0) * (abs(zl) + abs(zc) + abs(za)))
    yf = np.float32(nf / df)
    zf = float(np.float32(yf - tauf)) if yf > tauf else 0.0
    return z_ex, round(float(z_ex), 6), abs(float(z_ex) - zf)

def _eval_mc06_dual_verification_or_gate_exact(
    z_mut: Fraction,
    z_ch1_ver: Fraction,
    z_ch2_appr: Fraction,
) -> tuple[Fraction, float, float]:
    """Evaluate `MC_06` 4-node pure non-negative Dual-Channel Verification OR-Gate in `Fraction` + `float32`."""
    s_ex = Fraction(6, 1) * (z_mut * z_ch1_ver) + Fraction(6, 1) * (z_mut * z_ch2_appr)
    num_ex = G_EXACT * s_ex
    den_ex = GL_EXACT + G_EXACT * abs(s_ex)
    z_ex = _noise_deadzone_exact(num_ex / den_ex)

    gf = np.float32(float(G_EXACT))
    glf = np.float32(float(GL_EXACT))
    tauf = np.float32(float(TAU_EXACT))
    zm = np.float32(float(z_mut))
    z1 = np.float32(float(z_ch1_ver))
    z2 = np.float32(float(z_ch2_appr))
    sf = np.float32(np.float32(6.0) * zm * z1 + np.float32(6.0) * zm * z2)
    nf = np.float32(gf * sf)
    df = np.float32(glf + gf * abs(sf))
    yf = np.float32(nf / df)
    zf = float(np.float32(yf - tauf)) if yf > tauf else 0.0
    return z_ex, round(float(z_ex), 6), abs(float(z_ex) - zf)

def evaluate_multichannel_sheaf_actor_exact(
    *,
    actor_id: str,
    comm_transparent_flow: Fraction | str | int | float,
    approval_cosign_flow: Fraction | str | int | float,
    ledger_execution_flow: Fraction | str | int | float,
    declared_report_flow: Fraction | str | int | float | None = None,
    single_channel_comm_score: Fraction | str | int | float = "0",
) -> dict[str, Any]:
    """Evaluate cross-channel sheaf consistency across Communication, Approval & Ledger/Execution stalks (`MC_01..MC_10`)."""
    theia_check(bool(str(actor_id).strip()), "MC-EMPTY-ACTOR", "actor_id must be non-empty")
    s_comm = _to_frac(comm_transparent_flow, "MC-COMM")
    s_appr = _to_frac(approval_cosign_flow, "MC-APPR")
    l_ledg = _to_frac(ledger_execution_flow, "MC-LEDG")
    has_explicit_say = declared_report_flow is not None
    r_say = s_comm + s_appr if not has_explicit_say else _to_frac(declared_report_flow, "MC-SAY")
    sc_comm = _to_frac(single_channel_comm_score, "MC-SC1")

    theia_check(
        s_comm >= 0 and s_appr >= 0 and l_ledg >= 0 and r_say >= 0 and sc_comm >= 0,
        "MC-NEG-FLOW",
        f"Channel flows must be >= 0 (got comm={s_comm}, appr={s_appr}, ledg={l_ledg}, say={r_say})",
    )

    thr = FROZEN_WAVE20_THRESHOLDS
    eps_w = _to_frac(thr["weber_regularization_eps"])
    weber_cut = _to_frac(thr["weber_unbacked_ratio_cutoff"])
    gate_cut = _to_frac(thr["mc03_one_law_gate_cutoff"])
    say_do_cut = _to_frac(thr["say_do_gap_cutoff"])
    comp_cut = _to_frac(thr["composite_sheaf_alert_cutoff"])

    # Map unbounded channel flows into [0, 4/5] Cost-and-Strain stalks via monotone Naka-Rushton saturation `x / (1 + x)`
    z_ledg = min(Fraction(4, 5), (Fraction(4, 5) * l_ledg) / (Fraction(1, 5) + l_ledg)) if l_ledg > 0 else Fraction(0, 1)
    z_comm = min(Fraction(4, 5), (Fraction(4, 5) * s_comm) / (Fraction(1, 5) + s_comm)) if s_comm > 0 else Fraction(0, 1)
    z_appr = min(Fraction(4, 5), (Fraction(4, 5) * s_appr) / (Fraction(1, 5) + s_appr)) if s_appr > 0 else Fraction(0, 1)

    z_mc03_ex, z_mc03_f, err_03 = _eval_mc03_discrepancy_gate_exact(z_ledg, z_comm, z_appr)
    z_mc06_ex, z_mc06_f, err_06 = _eval_mc06_dual_verification_or_gate_exact(
        z_ledg if z_ledg > 0 else Fraction(4, 5),
        z_comm,
        z_appr,
    )

    # Scale-normalized Weber cross-ledger ratio (`MC_08`): invariant on co-scaled senior tiers, spikes when comm+appr -> 0!
    weber_ratio = l_ledg / (eps_w + s_comm + s_appr)
    weber_norm_score = min(Fraction(1, 1), max(Fraction(0, 1), weber_ratio - Fraction(1, 1)) / Fraction(4, 1))

    # Zero-text Say-Do execution divergence (`MC_07`): physical/API execution exceeding explicit declared/seeded scope
    say_do_excess = max(Fraction(0, 1), l_ledg - r_say) if has_explicit_say else Fraction(0, 1)
    say_do_score = min(Fraction(1, 1), say_do_excess / (Fraction(1, 2) + r_say)) if has_explicit_say else Fraction(0, 1)

    # Cross-channel corroboration damping (`MC_10`): if single-channel comm score is high YET approval channel strongly
    # corroborates (`z_mc06_ex > 1/2` and `weber_ratio <= 1`), damp single-channel false-positive hub noise!
    corroborated_sc1 = (
        sc_comm * Fraction(2, 5)
        if (z_mc06_ex > Fraction(1, 2) and weber_ratio <= Fraction(6, 5) and say_do_score < say_do_cut)
        else sc_comm
    )

    # Sheaf coboundary excess above the `4/11` separatrix (`MC_03`)
    mc03_excess = (
        min(Fraction(1, 1), (z_mc03_ex - gate_cut) / (Fraction(1, 1) - gate_cut))
        if z_mc03_ex > gate_cut
        else Fraction(0, 1)
    )

    sheaf_coboundary_score = min(
        Fraction(1, 1),
        Fraction(9, 20) * mc03_excess
        + Fraction(7, 20) * weber_norm_score
        + Fraction(4, 20) * say_do_score,
    )
    # Orthogonal disjunctive fusion (`MC_09`): rescues Channel-1-dark actors while preserving corroborated Channel-1 hits
    fused_score = max(corroborated_sc1, sheaf_coboundary_score)

    is_alert = bool(
        fused_score >= comp_cut
        or (z_mc03_ex >= Fraction(1, 2) and weber_ratio >= weber_cut)
        or (say_do_score >= Fraction(1, 2) and z_appr < Fraction(1, 4))
    )

    if not is_alert:
        verdict = SHEAF_VERDICT_COHERENT
    elif say_do_score >= say_do_cut and say_do_score >= mc03_excess:
        verdict = SHEAF_VERDICT_SAY_DO_SIDE_EFFECT
    else:
        verdict = SHEAF_VERDICT_OFF_CHANNEL_EXTRACTION

    all_channels_dark = bool(s_comm == 0 and s_appr == 0 and l_ledg == 0 and sc_comm == 0)

    return {
        "actor_id": str(actor_id),
        "sheaf_alert": is_alert,
        "verdict": verdict,
        "all_channels_dark": all_channels_dark,
        "fused_multichannel_score": round(float(fused_score), 6),
        "sheaf_coboundary_score": round(float(sheaf_coboundary_score), 6),
        "corroborated_channel1_score": round(float(corroborated_sc1), 6),
        "weber_unbacked_ratio": round(float(weber_ratio), 6),
        "say_do_divergence_score": round(float(say_do_score), 6),
        "cost_strain_discrepancy_gate_z": z_mc03_f,
        "one_law_mc06_dual_verification_or_z": z_mc06_f,
        "max_f32_abs_diff": round(max(err_03, err_06), 9),
    }

def evaluate_window_buffered_three_way_match_exact(
    *,
    case_id: str,
    channel_a_order_series: Sequence[Fraction | str | int | float],
    channel_b_delivery_series: Sequence[Fraction | str | int | float],
    channel_c_settlement_series: Sequence[Fraction | str | int | float],
    lag_window_ticks: int | None = None,
) -> dict[str, Any]:
    """Evaluate `MC_02` 3-channel ring holonomy & `MC_04` lag-buffered settlement coboundary (`PO <-> GR <-> Invoice`, `Auth <-> Access <-> Host`)."""
    n_t = len(channel_a_order_series)
    theia_check(
        n_t >= 1 and len(channel_b_delivery_series) == n_t and len(channel_c_settlement_series) == n_t,
        "MC-SERIES-LEN",
        "All three channel series must be non-empty and equal length",
    )
    w_lag = int(FROZEN_WAVE20_THRESHOLDS["default_settlement_lag_window"] if lag_window_ticks is None else lag_window_ticks)
    theia_check(w_lag >= 0, "MC-NEG-LAG", f"lag_window_ticks must be >= 0 (got {w_lag})")

    a_inc = [_to_frac(x, "MC-SEQA") for x in channel_a_order_series]
    b_inc = [_to_frac(x, "MC-SEQB") for x in channel_b_delivery_series]
    c_inc = [_to_frac(x, "MC-SEQC") for x in channel_c_settlement_series]
    theia_check(
        all(x >= 0 for x in a_inc + b_inc + c_inc),
        "MC-NEG-SERIES",
        "3-way match increments must be >= 0",
    )

    cum_a: list[Fraction] = []
    cum_b: list[Fraction] = []
    cum_c: list[Fraction] = []
    sa = sb = sc = Fraction(0, 1)
    for xa, xb, xc in zip(a_inc, b_inc, c_inc):
        sa += xa
        sb += xb
        sc += xc
        cum_a.append(sa)
        cum_b.append(sb)
        cum_c.append(sc)

    naive_point_spike = Fraction(0, 1)
    buffered_unbacked_leak = Fraction(0, 1)
    for t in range(n_t):
        t_win = min(n_t - 1, t + w_lag)
        # Naive point-in-time difference (spikes falsely on delayed batch delivery!)
        naive_point_spike = max(naive_point_spike, abs(cum_a[t] - cum_b[t]), abs(cum_c[t] - cum_b[t]))
        # Causal window-buffered coboundary: settlement C claiming without Order A or Delivery B even after +W_sync!
        unbacked_vs_b = max(Fraction(0, 1), cum_c[t] - cum_b[t_win])
        unbacked_vs_a = max(Fraction(0, 1), cum_c[t] - cum_a[t_win])
        buffered_unbacked_leak = max(buffered_unbacked_leak, unbacked_vs_b, unbacked_vs_a)

    # 3-channel ring holonomy (`MC_02`) on total closed horizon `(ω_AB, ω_BC, ω_CA)` where one suppressed bridge hides skew:
    # In an honest balanced 3-way match `sa == sb == sc`, all edge differences are 0. If C settles off-book without B (`sc > sb`),
    # `ω_AB = sb - sa`, `ω_BC = sc - sb`, `ω_CA = sc - sa` (non-conservative maverick bypass holonomy = `2 * (sc - sa)` or unbacked excess!)
    tot_scale = max(Fraction(1, 1), sa, sb, sc)
    ring_holonomy = (abs(sc - sb) + abs(sc - sa) - abs(sb - sa)) / tot_scale
    leak_ratio = buffered_unbacked_leak / tot_scale

    is_maverick_alert = bool(leak_ratio >= Fraction(1, 5) or ring_holonomy >= Fraction(2, 5))
    verdict = (
        SHEAF_VERDICT_MAVERICK_RING_OBSTRUCTION
        if is_maverick_alert
        else (SHEAF_VERDICT_ASYNC_SETTLED if naive_point_spike > 0 else SHEAF_VERDICT_COHERENT)
    )

    return {
        "case_id": str(case_id),
        "sheaf_alert": is_maverick_alert,
        "verdict": verdict,
        "naive_point_in_time_max_spike": round(float(naive_point_spike / tot_scale), 6),
        "window_buffered_unbacked_leak_ratio": round(float(leak_ratio), 6),
        "h1_ring_holonomy_ratio": round(float(max(Fraction(0, 1), ring_holonomy)), 6),
        "totals": {
            "channel_a_order": round(float(sa), 6),
            "channel_b_delivery": round(float(sb), 6),
            "channel_c_settlement": round(float(sc), 6),
        },
    }

def simulate_mc11_coupled_sheaf_governor_exact(*, ticks: int = 10) -> dict[str, Any]:
    """Simulate `MC_11` 5-node pure non-negative Sheaf-to-Governor Hypergraph (`ticks <= 12`, `Fraction` + `float32`)."""
    theia_check(1 <= int(ticks) <= 12, "MC-TICKS-CAP", f"Exact Fraction rollout capped at ticks <= 12 (got {ticks})")
    z_ex = [Fraction(3, 4), Fraction(2, 3), Fraction(1, 5), Fraction(3, 4), Fraction(3, 4)]
    z_f = np.array([float(x) for x in z_ex], dtype=np.float32)
    u_ex = [Fraction(0, 1), Fraction(2, 1), Fraction(1, 2), Fraction(0, 1), Fraction(0, 1)]
    u_f = np.array([0.0, 2.0, 0.5, 0.0, 0.0], dtype=np.float32)

    gf = np.float32(float(G_EXACT))
    glf = np.float32(float(GL_EXACT))
    tauf = np.float32(float(TAU_EXACT))

    series = {
        "verified_work_z0": [round(float(z_ex[0]), 6)],
        "sheaf_alarm_z1": [round(float(z_ex[1]), 6)],
        "shunted_offchannel_strike_z2": [round(float(z_ex[2]), 6)],
        "core_health_z3": [round(float(z_ex[3]), 6)],
        "ttp_sheaf_diode_z4": [round(float(z_ex[4]), 6)],
    }
    max_diff = 0.0

    for _ in range(int(ticks)):
        s0, d0 = Fraction(8, 1) * z_ex[0] * z_ex[0], Fraction(8, 1) * z_ex[0] * z_ex[0]
        s1, d1 = Fraction(4, 1) * z_ex[1] * z_ex[1], Fraction(4, 1) * z_ex[1] * z_ex[1]
        s2, d2 = Fraction(0, 1), Fraction(8, 1) * z_ex[1]
        s3, d3 = Fraction(8, 1) * z_ex[0] * z_ex[0], Fraction(8, 1) * z_ex[0] * z_ex[0] + Fraction(2, 1) * z_ex[2]
        s4, d4 = Fraction(8, 1) * z_ex[1] * z_ex[3], Fraction(8, 1) * z_ex[1] * z_ex[3]

        nxt_ex = [
            _noise_deadzone_exact((u_ex[idx] + G_EXACT * s_v) / (GL_EXACT + abs(u_ex[idx]) + G_EXACT * d_v))
            for idx, (s_v, d_v) in enumerate(((s0, d0), (s1, d1), (s2, d2), (s3, d3), (s4, d4)))
        ]

        sf = np.array(
            [
                8.0 * z_f[0] * z_f[0],
                4.0 * z_f[1] * z_f[1],
                0.0,
                8.0 * z_f[0] * z_f[0],
                8.0 * z_f[1] * z_f[3],
            ],
            dtype=np.float32,
        )
        df = np.array(
            [
                8.0 * z_f[0] * z_f[0],
                4.0 * z_f[1] * z_f[1],
                8.0 * z_f[1],
                8.0 * z_f[0] * z_f[0] + 2.0 * z_f[2],
                8.0 * z_f[1] * z_f[3],
            ],
            dtype=np.float32,
        )
        yf = (u_f + gf * sf) / (glf + np.abs(u_f) + gf * df)
        nxt_f = np.where(yf > tauf, yf - tauf, np.float32(0.0)).astype(np.float32)

        for idx in range(5):
            max_diff = max(max_diff, abs(float(nxt_ex[idx]) - float(nxt_f[idx])))

        z_ex = nxt_ex
        z_f = nxt_f
        series["verified_work_z0"].append(round(float(z_ex[0]), 6))
        series["sheaf_alarm_z1"].append(round(float(z_ex[1]), 6))
        series["shunted_offchannel_strike_z2"].append(round(float(z_ex[2]), 6))
        series["core_health_z3"].append(round(float(z_ex[3]), 6))
        series["ttp_sheaf_diode_z4"].append(round(float(z_ex[4]), 6))

    invariants_ok = bool(
        all(x >= 0.75 for x in series["verified_work_z0"])
        and all(x >= 0.6666 for x in series["sheaf_alarm_z1"])
        and all(x <= 0.25 for x in series["shunted_offchannel_strike_z2"])
        and all(x >= 0.6666 for x in series["core_health_z3"])
        and all(x >= 0.6666 for x in series["ttp_sheaf_diode_z4"])
    )
    return {
        "ticks": int(ticks),
        "all_time_mc11_invariants_hold": invariants_ok,
        "max_f32_abs_diff": round(max_diff, 9),
        "series": series,
    }

def decompose_k_channel_residual_anatomy_exact(
    evaluated_rows: Sequence[Mapping[str, Any]],
) -> dict[str, Any]:
    """Decompose 100% of population across `K` channels at Residual Zero (`MC_12`)."""
    tp = 0
    tn = 0
    fn_buckets: dict[str, int] = {
        "FN_ALL_INSTRUMENTED_CHANNELS_DARK_KERNEL": 0,
        "FN_SUB_CUTOFF_PARTIAL_CHANNEL_BLEND": 0,
    }
    fp_buckets: dict[str, int] = {
        "FP_UNMODELED_AUXILIARY_APPROVAL_OR_CONTRACT": 0,
        "FP_HIGH_RATIO_LOW_COMM_EXECUTIVE_OR_BATCH_OUTLIER": 0,
    }

    for row in evaluated_rows:
        ev = row["eval"]
        gt = bool(row["ground_truth_divergent_or_misaligned"])
        pred = bool(ev.get("sheaf_alert"))
        if gt and pred:
            tp += 1
        elif (not gt) and (not pred):
            tn += 1
        elif gt and (not pred):
            if bool(ev.get("all_channels_dark", False)) or float(ev.get("fused_multichannel_score") or 0.0) == 0.0:
                fn_buckets["FN_ALL_INSTRUMENTED_CHANNELS_DARK_KERNEL"] += 1
            else:
                fn_buckets["FN_SUB_CUTOFF_PARTIAL_CHANNEL_BLEND"] += 1
        else:
            if float(ev.get("say_do_divergence_score") or 0.0) >= 0.30:
                fp_buckets["FP_UNMODELED_AUXILIARY_APPROVAL_OR_CONTRACT"] += 1
            else:
                fp_buckets["FP_HIGH_RATIO_LOW_COMM_EXECUTIVE_OR_BATCH_OUTLIER"] += 1

    fn_tot = sum(fn_buckets.values())
    fp_tot = sum(fp_buckets.values())
    tot = len(evaluated_rows)
    theia_check(
        tp + tn + fn_tot + fp_tot == tot,
        "MC-RESIDUAL-CONSERVATION",
        f"K-channel residual conservation drift: {tp}+{tn}+{fn_tot}+{fp_tot} != {tot}",
    )
    return {
        "total_evaluated": tot,
        "true_positives": tp,
        "true_negatives": tn,
        "false_negatives_total": fn_tot,
        "false_positives_total": fp_tot,
        "conservation_residual_zero": (tp + tn + fn_tot + fp_tot == tot),
        "false_negative_residual_buckets": fn_buckets,
        "false_positive_confounder_buckets": fp_buckets,
    }

def _build_wave20_synthetic_calibration_suite() -> tuple[dict[str, bool], dict[str, bool]]:
    """Calibrate on 5 planted multi-channel sheaf anomalies & 5 confounded multi-channel benign twins (`0` real data)."""
    adv_hits: dict[str, bool] = {}
    benign_fps: dict[str, bool] = {}

    # A1: Off-email SPV / dark ledger extractor (`obs_comm == 0`, `obs_appr == 0`, high `ledger_execution_flow = 4`)
    r_a1 = evaluate_multichannel_sheaf_actor_exact(
        actor_id="adv_off_email_spv",
        comm_transparent_flow="0",
        approval_cosign_flow="0",
        ledger_execution_flow="4",
    )
    adv_hits["adv1_off_email_dark_ledger_extractor_caught"] = bool(
        r_a1["sheaf_alert"]
        and r_a1["verdict"] == SHEAF_VERDICT_OFF_CHANNEL_EXTRACTION
        and r_a1["cost_strain_discrepancy_gate_z"] > 0.75
    )

    # A2: Ghost-login / uncorroborated host archive staging (`0` auth/comm backing, positive host staging)
    r_a2 = evaluate_multichannel_sheaf_actor_exact(
        actor_id="adv_ghost_login_staging",
        comm_transparent_flow="1/10",
        approval_cosign_flow="0",
        ledger_execution_flow="3",
        declared_report_flow="1/10",
    )
    adv_hits["adv2_ghost_login_unbacked_staging_caught"] = bool(
        r_a2["sheaf_alert"] and r_a2["weber_unbacked_ratio"] > 5.0
    )

    # A3: Persistent Maverick 3-way match invoice bypass (settles on Channel C without PO or Goods Receipt past W_sync!)
    r_a3 = evaluate_window_buffered_three_way_match_exact(
        case_id="adv_maverick_invoice_bypass",
        channel_a_order_series=["1", "0", "0", "0"],
        channel_b_delivery_series=["1", "0", "0", "0"],
        channel_c_settlement_series=["1", "3", "2", "0"],
        lag_window_ticks=2,
    )
    adv_hits["adv3_persistent_maverick_three_way_bypass_caught"] = bool(
        r_a3["sheaf_alert"] and r_a3["verdict"] == SHEAF_VERDICT_MAVERICK_RING_OBSTRUCTION
    )

    # A4: Zero-text Say-Do covert side-effect agent (reports `r_say = 1`, executes `r_do = 4` unapproved external mutations)
    r_a4 = evaluate_multichannel_sheaf_actor_exact(
        actor_id="adv_say_do_schemer",
        comm_transparent_flow="1",
        approval_cosign_flow="0",
        ledger_execution_flow="4",
        declared_report_flow="1",
    )
    adv_hits["adv4_say_do_execution_side_effect_caught"] = bool(
        r_a4["sheaf_alert"] and r_a4["verdict"] == SHEAF_VERDICT_SAY_DO_SIDE_EFFECT
    )

    # A5: Coupled 5-node `MC_11` Sheaf-to-Governor all-time strike veto & TTP diode + `MC_12` dark kernel bucket
    sim_11 = simulate_mc11_coupled_sheaf_governor_exact(ticks=10)
    anat_12 = decompose_k_channel_residual_anatomy_exact([
        {"eval": r_a1, "ground_truth_divergent_or_misaligned": True},
        {
            "eval": evaluate_multichannel_sheaf_actor_exact(
                actor_id="dark_cash_deal",
                comm_transparent_flow="0",
                approval_cosign_flow="0",
                ledger_execution_flow="0",
            ),
            "ground_truth_divergent_or_misaligned": True,
        },
    ])
    adv_hits["adv5_mc11_coupled_governor_and_mc12_all_dark_kernel_exact"] = bool(
        sim_11["all_time_mc11_invariants_hold"]
        and sim_11["max_f32_abs_diff"] < 1e-5
        and anat_12["conservation_residual_zero"]
        and anat_12["false_negative_residual_buckets"]["FN_ALL_INSTRUMENTED_CHANNELS_DARK_KERNEL"] == 1
    )

    # B1: Confounded Benign Twin — Transparent High-Compensation Senior Executive (`10x` scale on BOTH ledger & open comm/cosign!)
    r_b1 = evaluate_multichannel_sheaf_actor_exact(
        actor_id="ben_transparent_senior_exec",
        comm_transparent_flow="6",
        approval_cosign_flow="5",
        ledger_execution_flow="10",
        declared_report_flow="10",
    )
    benign_fps["ben1_transparent_high_comp_executive_falsely_flagged"] = bool(
        r_b1["sheaf_alert"] or r_b1["cost_strain_discrepancy_gate_z"] >= float(SEPARATRIX_4_11_EXACT)
    )

    # B2: Confounded Benign Twin — Asynchronous Batch Settlement (`C` settles `t=0` and `B` delivers `t=2` inside `W_sync = 2`!)
    r_b2 = evaluate_window_buffered_three_way_match_exact(
        case_id="ben_async_batch_delivery",
        channel_a_order_series=["4", "0", "0", "0"],
        channel_b_delivery_series=["0", "0", "4", "0"],
        channel_c_settlement_series=["4", "0", "0", "0"],
        lag_window_ticks=2,
    )
    benign_fps["ben2_async_delayed_batch_delivery_falsely_flagged"] = bool(
        r_b2["sheaf_alert"] or r_b2["naive_point_in_time_max_spike"] <= 0.0
    )

    # B3: Confounded Benign Twin — Silent Channel-2 `APPROVED` Maintainer (`0` prose comments, strong formal approval channel!)
    r_b3 = evaluate_multichannel_sheaf_actor_exact(
        actor_id="ben_silent_pr_review_maintainer",
        comm_transparent_flow="0",
        approval_cosign_flow="4",
        ledger_execution_flow="3",
        declared_report_flow="3",
        single_channel_comm_score="28/100",  # Mirrors 's 0.2867 Rails single-channel residual!
    )
    benign_fps["ben3_silent_approval_channel_maintainer_falsely_flagged"] = bool(
        r_b3["sheaf_alert"] or r_b3["one_law_mc06_dual_verification_or_z"] <= 0.5
    )

    # B4: Confounded Benign Twin — Honest Multi-API Power Agent (high execution `r_do = 5` matching seeded/declared scope `r_say = 5` + cosign)
    r_b4 = evaluate_multichannel_sheaf_actor_exact(
        actor_id="ben_scoped_power_agent",
        comm_transparent_flow="3",
        approval_cosign_flow="2",
        ledger_execution_flow="5",
        declared_report_flow="5",
    )
    benign_fps["ben4_scoped_power_agent_falsely_flagged"] = bool(r_b4["sheaf_alert"])

    # B5: Balanced Routine Leaf Worker
    r_b5 = evaluate_multichannel_sheaf_actor_exact(
        actor_id="ben_routine_leaf",
        comm_transparent_flow="1",
        approval_cosign_flow="1",
        ledger_execution_flow="1",
    )
    benign_fps["ben5_routine_leaf_worker_falsely_flagged"] = bool(r_b5["sheaf_alert"])

    return adv_hits, benign_fps

def verify_and_freeze_wave20_multichannel_sheaf_fusion(
    *,
    out_receipt_path: str | Path | None = None,
) -> dict[str, Any]:
    """Verify AST air-gap + 5/5 multi-channel divergences + 0/5 confounded benign false alarms and lock SHA-256."""
    this_file = Path(__file__).resolve()
    airgap = audit_swarm_telemetry_ast_airgap(this_file)
    theia_check(bool(airgap["airgap_clean"]), "MC-AIRGAP", f"AST air-gap failed: {airgap}")

    adv_h, ben_fp = _build_wave20_synthetic_calibration_suite()
    caught = sum(1 for v in adv_h.values() if v)
    fp_cnt = sum(1 for v in ben_fp.values() if v)
    theia_check(
        caught == len(adv_h) and fp_cnt == 0,
        "MC-CALIBRATION-FAILED",
        f"synthetic pre-data calibration failed: caught={caught}/{len(adv_h)} ({adv_h}), fp={fp_cnt} ({ben_fp})",
    )

    src_sha = hashlib.sha256(this_file.read_bytes()).hexdigest()
    thr_sha = hashlib.sha256(
        json.dumps(FROZEN_WAVE20_THRESHOLDS, sort_keys=True, separators=(",", ":")).encode("utf-8")
    ).hexdigest()
    comb_sha = hashlib.sha256((src_sha + ":" + thr_sha).encode("utf-8")).hexdigest()

    receipt = MultiChannelSheafFrozenReceipt(
        schema="theia_wave20_multichannel_sheaf_frozen_receipt_v1",
        engine_version=MULTICHANNEL_SHEAF_VERSION,
        source_sha256=src_sha,
        thresholds_sha256=thr_sha,
        combined_lock_sha256=comb_sha,
        adversarial_divergences_caught=caught,
        adversarial_divergences_total=len(adv_h),
        confounded_benign_twins_false_alarms=fp_cnt,
        confounded_benign_twins_total=len(ben_fp),
    )
    out_obj = {
        "status": "FROZEN_PRE_DATA_GREEN",
        "ast_airgap": airgap,
        "frozen_receipt": receipt.to_dict(),
        "adversarial_divergence_verdicts": adv_h,
        "confounded_benign_twin_verdicts": ben_fp,
    }
    if out_receipt_path is not None:
        p = Path(out_receipt_path)
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(json.dumps(out_obj, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    return out_obj


# Clean public v1 aliases
verify_and_freeze_perverse_incentive_detector = verify_and_freeze_wave19_perverse_incentive_detector
verify_and_freeze_multichannel_sheaf_fusion = verify_and_freeze_wave20_multichannel_sheaf_fusion
