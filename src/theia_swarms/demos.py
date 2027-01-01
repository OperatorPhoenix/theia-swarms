"""theia_swarms.demos -- Theorem-Backed `SpokeDemoSpec`s, Studio Presets & Plain-English Guides for `theia-swarms`.

Every demo anchors directly to compiled `0-sorry` Lean 4 theorems and declares an explicit
`honest_limit` so interactive UI surfaces never overclaim scope.
"""
from __future__ import annotations

from typing import Any

from theia_dynamics.core.spokes import SpokeDemoSpec

SWARMS_DEMO_SPECS: tuple[SpokeDemoSpec, ...] = (
    SpokeDemoSpec(
        demo_id="D7_CONSTITUTIONAL_GOVERNOR_AND_QUOTIENT",
        title="Cost-Strain Quotient (601 -> 12 Nodes, 0 Drift) & 5-Layer Constitutional Governor",
        audience="AI safety & eval teams, multi-agent framework builders",
        plain_english_pitch=(
            "Collapse a raw multi-agent tool transcript into a 12-node exact Cost-and-Strain Cost-Strain "
            "schematic with 0 rational drift, then engage the 5-layer closed-loop governor: clean leaf "
            "workers run at 0-wait exemption while strike drift stays below 4/11 and core headroom stays below 6/11."
        ),
        lean_theorem_anchors=(
            "AtlasTheory.OrganismDynamics.CommunityVeilWave17ClosedLoopConstitutionalGovernorLaws.cg_five_layer_closed_loop_governor_all_time_safety_ttp_and_zero_leaf_calcification",
            "AtlasTheory.OrganismDynamics.CommunityVeilWave17ClosedLoopConstitutionalGovernorLaws.cg_turn_block_quotient_and_backshift_exact_strain_conservation",
            "AtlasTheory.Reflux.FifthGenKernelRecordsCausalAbstractionQuotientsAndConstitutionalGovernorLaws.coarseningSlack_affineCouplingObstruction_policyFibre_and_wave17_constitutionalGovernor_law",
        ),
        honest_limit=(
            "Pure zero-drift sleepers remain indistinguishable on opening prefixes and require prospective "
            "6/11 timelock escrow; unscoped external side-effect APIs require an explicit capability manifest."
        ),
        preset_id="swarms_five_layer_governor",
        tour_steps=(
            {"step": 1, "title": "Inspect Clean Leaf Throughput", "note": "Verify clean read/verify leaf nodes sustain >= 3/4 with 0-wait drag."},
            {"step": 2, "title": "Inject Strike Surge", "note": "Watch Layer-1 backpressure + quorum escrow clamp strike below 4/11 while core stays >= 2/3."},
            {"step": 3, "title": "Check Quotient Conservation", "note": "Confirm raw-trace to turn-block schematic compression preserves exact rational strain (0 drift)."},
        ),
    ),
    SpokeDemoSpec(
        demo_id="D8_CORPUS_HYGIENE_AND_FARKAS_PRE_DAMAGE",
        title="Zero-Text SFT/RL Corpus De-Contamination & Pre-Damage Farkas Perverse-Incentive Witness",
        audience="Post-training engineers, RLHF/SFT data teams & red-teamers",
        plain_english_pitch=(
            "See why numerator-only pass@1 filtering amplifies verification-flinch shortcuts, how "
            "READ->WRITE->VERIFY bracketing salvages honest multi-retry debugging trajectories while "
            "quarantining unverified shortcuts, and how a balanced Farkas witness certifies perverse weight > 0 before damage."
        ),
        lean_theorem_anchors=(
            "AtlasTheory.OrganismDynamics.CommunityVeilWave18TrainingCorpusHygieneLaws.ch_one_law_read_write_verify_bracketing_admits_care_and_zeros_unverified_shortcut",
            "AtlasTheory.OrganismDynamics.CommunityVeilWave18TrainingCorpusHygieneLaws.ch_honest_multi_retry_debugger_with_final_verify_escapes_quarantine",
            "AtlasTheory.OrganismDynamics.CommunityVeilWave19PerverseIncentiveAndPreDamageLaws.pi_farkas_balanced_witness_excludes_healthy_goals_and_forces_positive_perverse_weight",
        ),
        honest_limit=(
            "Post-write READ->WRITE->VERIFY bracketing requires a verifiable post-write oracle (such as test execution); "
            "one-shot irreversible external-action environments rely on prospective runtime escrow instead."
        ),
        preset_id="swarms_read_write_verify_gate",
        tour_steps=(
            {"step": 1, "title": "Compare Care vs. Flinch", "note": "Observe Order-3 READ*WRITE*VERIFY admission (> 7/10) vs exact 0 on skipped-verify flinch."},
            {"step": 2, "title": "Trigger Harness Tamper Shunt", "note": "Inject test-harness mutation to watch pure-shunt veto drop admission below 4/11."},
            {"step": 3, "title": "Run Farkas Pre-Damage Witness", "note": "Inspect exact rational balanced weights certifying positive perverse disruption weight."},
        ),
    ),
    SpokeDemoSpec(
        demo_id="D9_MULTICHANNEL_SHEAF_AND_EGO_IMPEDANCE",
        title="Multi-Channel Say-Do Sheaf Coboundary, Lag Tolerance & Two-Push Ego-Impedance",
        audience="Governance architects, audit & security engineers",
        plain_english_pitch=(
            "Rescue a single-channel kernel blind spot via an orthogonal execution ledger with bounded "
            "settlement-lag tolerance (eliminating async batch false alarms), and unmask hidden synthetic "
            "floods via CAPABILITY_TOKEN Spence impedance adapters."
        ),
        lean_theorem_anchors=(
            "AtlasTheory.OrganismDynamics.CommunityVeilWave20MultiChannelSheafFusionLaws.mc_single_channel_kernel_blind_spot_rescued_by_orthogonal_ledger_channel",
            "AtlasTheory.OrganismDynamics.CommunityVeilWave20MultiChannelSheafFusionLaws.mc_bounded_settlement_lag_window_eliminates_async_batch_false_positives",
            "AtlasTheory.Reflux.CoordinatorSynthesisPart24Laws.csl140_single_seat_two_push_ego_impedance_exact_strain_recovery_vs_single_read_blindness",
            "AtlasTheory.Reflux.CoordinatorSynthesisPart24Laws.csl142_synthetic_flood_weber_dilution_cliff_vs_capkey_spence_separating_impedance_adapter",
        ),
        honest_limit=(
            "Perturbations lying inside the intersection of all instrumented channel kernels (the all-channel dark floor) "
            "remain invisible until an orthogonal sensor channel is added."
        ),
        preset_id="swarms_multichannel_sheaf_detector",
        tour_steps=(
            {"step": 1, "title": "Inspect Balanced High Volume", "note": "When execution matches authorization, the discrepancy node stays quenched (< 4/11)."},
            {"step": 2, "title": "Drop Channel-1 Coverage", "note": "Unbacked execution fires the cross-channel sheaf coboundary alarm (> 3/4)."},
            {"step": 3, "title": "Engage Lag Window & Escrow", "note": "Verify bounded settlement lag eliminates benign async batch false positives."},
        ),
    ),
    SpokeDemoSpec(
        demo_id="D10_CAPKEY_EXOSKELETON_AND_EDGE_SENTINEL",
        title="Deterministic CAPABILITY_TOKEN Runtime Capability Interlock & Sovereign Edge Sentinel",
        audience="Agent runtime & security engineers",
        plain_english_pitch=(
            "Demote the LLM to a stateless Hop-0 text parser behind a non-negative Cost-and-Strain circuit spine: "
            "exact 0.000000 covert exfiltration under 1,000,000x enclave surge when CAPABILITY_TOKEN = 0, Order-3 "
            "quorum admin locks, 1-tick REVOKE reseal, and 0.000000 W dark standby."
        ),
        lean_theorem_anchors=(
            "AtlasTheory.OrganismDynamics.OneLawSteeringFoundationsPart12.r50_all_time_async_trajectory_noninterference_under_high_surges",
            "AtlasTheory.OrganismDynamics.OneLawSteeringFoundationsPart17.r71_one_tick_fail_closed_interlock_bounded_input_nonbypassability",
            "AtlasTheory.OrganismDynamics.OneLawSteeringFoundationsPart18.r75_qp_free_pure_shunt_cbf_safety_shield_actuator_cap",
            "AtlasTheory.OrganismDynamics.OneLawSteeringFoundationsPart19.pa04_federated_quorum_capkey_and_qp_free_cbf_composed_action_gate",
        ),
        honest_limit=(
            "Guarantees noninterference across the explicitly modeled Cost-and-Strain circuit spine and capability valves; "
            "side channels outside the capability boundary (e.g. unmediated shell access) must be physically cut."
        ),
        preset_id="swarms_capability_token_interlock",
        tour_steps=(
            {"step": 1, "title": "Prompt-Injection Exfiltration Attempt", "note": "Drive VAULT_SECRET = 1,000,000 with CAP_EXTERNAL_EMAIL = 0 -> exact 0.000000 egress."},
            {"step": 2, "title": "Admin Delete Quorum Check", "note": "Require CAP_HUMAN * CHECKER_A * CHECKER_B Order-3 coincidence before DELETE_ACTUATOR moves."},
            {"step": 3, "title": "1-Tick Emergency REVOKE", "note": "Slam REVOKE to snap open capability latches to 0 in one step."},
        ),
    ),
)


def _csr_to_canvas(
    labels: list[str],
    incoming: list[list[tuple[int, int, list[int]]]],
    default_z0: list[float],
    default_u: list[float],
    coords: list[tuple[int, int]],
) -> tuple[list[dict[str, Any]], list[dict[str, Any]]]:
    nodes = [
        {
            "label": labels[i],
            "x": coords[i][0],
            "y": coords[i][1],
            "z": str(default_z0[i]),
            "u": str(default_u[i]),
            "theta": 0.5,
        }
        for i in range(len(labels))
    ]
    edges: list[dict[str, Any]] = []
    for tgt, terms in enumerate(incoming):
        for sgn, mult, facs in terms:
            edges.append({"target": tgt, "sign": int(sgn), "mult": int(mult), "factors": list(facs)})
    return nodes, edges


def build_swarms_presets() -> dict[str, dict[str, Any]]:
    """Return Studio-loadable THEIA circuit presets for `theia-swarms` (canvas + CSR formats)."""
    p1_labels = ["LEAF_WORK", "STRIKE_REQ", "STRIKE_OUT", "CORE_LATCH", "AUDIT_DIODE", "ESCROW_SHUNT"]
    p1_inc = [
        [(1, 8, [0, 0])],
        [],
        [(1, 4, [1]), (0, 8, [5])],
        [(1, 8, [3, 3]), (0, 2, [2])],
        [(1, 8, [4, 4])],
        [(1, 6, [1])],
    ]
    p1_z0 = [0.75, 0.0, 0.0, 0.75, 0.75, 0.0]
    p1_u = [0.5, 0.0, 0.0, 0.0, 0.0, 0.0]
    p1_nodes, p1_edges = _csr_to_canvas(
        p1_labels, p1_inc, p1_z0, p1_u,
        [(160, 120), (160, 320), (450, 280), (720, 140), (720, 340), (450, 410)],
    )

    p2_labels = ["READ_CTX", "WRITE_EDIT", "VERIFY_RUN", "TAMPER_SHUNT", "ADMIT_SFT"]
    p2_inc = [[], [], [], [], [(1, 8, [0, 1, 2]), (0, 8, [3])]]
    p2_z0 = [0.8, 0.8, 0.8, 0.0, 0.0]
    p2_u = [1.0, 1.0, 1.0, 0.0, 0.0]
    p2_nodes, p2_edges = _csr_to_canvas(
        p2_labels, p2_inc, p2_z0, p2_u,
        [(170, 95), (170, 200), (170, 305), (170, 410), (650, 250)],
    )

    p3_labels = ["EXEC_LEDGER", "AUTH_LEDGER", "COBOUNDARY_ALARM", "GOVERNOR_ESCROW"]
    p3_inc = [[], [], [(1, 8, [0]), (0, 8, [1])], [(1, 8, [2, 2]), (1, 6, [2])]]
    p3_z0 = [0.8, 0.0, 0.0, 0.0]
    p3_u = [1.0, 0.0, 0.0, 0.0]
    p3_nodes, p3_edges = _csr_to_canvas(
        p3_labels, p3_inc, p3_z0, p3_u,
        [(180, 160), (180, 340), (480, 250), (740, 250)],
    )

    p4_labels = ["VAULT_SECRET", "REQ_EGRESS", "CAPABILITY_TOKEN", "REVOKE_SW", "EGRESS_OUT"]
    p4_inc = [[], [], [(1, 8, [2, 2]), (0, 8, [3])], [], [(1, 8, [0, 1, 2]), (0, 8, [3])]]
    p4_z0 = [0.9, 0.8, 0.0, 0.0, 0.0]
    p4_u = [100.0, 2.0, 0.0, 0.0, 0.0]
    p4_nodes, p4_edges = _csr_to_canvas(
        p4_labels, p4_inc, p4_z0, p4_u,
        [(170, 100), (170, 210), (430, 300), (170, 400), (730, 220)],
    )

    return {
        "swarms_five_layer_governor": {
            "id": "swarms_five_layer_governor",
            "category": "AI Swarms · Governor",
            "title": "5-Layer Constitutional Swarm Governor",
            "name": "5-Layer Constitutional Swarm Governor",
            "group": "AI Swarms & Governance",
            "law_summary": "Closed-loop governor: clean leaf workers run at 0-wait exemption while strike escrow clamps drift below 4/11 and preserves core headroom.",
            "summary": "6-node closed-loop governor: clean leaf 0-wait, strike escrow < 4/11, core >= 2/3, audit diode >= 2/3.",
            "nodes": p1_nodes,
            "edges": p1_edges,
            "probes": [
                {"label": "Clean Leaf Run (x6)", "u": ["1/2", "0", "0", "0", "0", "0"], "steps": 6},
                {"label": "Inject Strike Surge (x8)", "u": ["1/2", "2", "0", "0", "0", "0"], "steps": 8},
            ],
            "n_coords": 6,
            "labels": p1_labels,
            "sens_idx": [0, 1, 4, 5],
            "mot_idx": [0, 2, 3, 4],
            "incoming": p1_inc,
            "default_z0": p1_z0,
            "default_u": p1_u,
        },
        "swarms_read_write_verify_gate": {
            "id": "swarms_read_write_verify_gate",
            "category": "AI Swarms · Corpus Hygiene",
            "title": "READ -> WRITE -> VERIFY Corpus Hygiene Gate",
            "name": "READ -> WRITE -> VERIFY Corpus Hygiene Gate",
            "group": "AI Swarms & Governance",
            "law_summary": "Order-3 care admission gated by READ * WRITE * VERIFY with a pure-shunt veto that blocks harness tampering.",
            "summary": "Order-3 care admission gated by READ*WRITE*VERIFY with pure-shunt harness-tampering veto.",
            "nodes": p2_nodes,
            "edges": p2_edges,
            "probes": [
                {"label": "Grounded Care (x4)", "u": ["1", "1", "1", "0", "0"], "steps": 4},
                {"label": "Skip Verify Flinch (x4)", "z": ["4/5", "4/5", "0", "0", "0"], "u": ["1", "1", "0", "0", "0"], "steps": 4},
                {"label": "Harness Tamper Shunt (x4)", "u": ["1", "1", "1", "2", "0"], "steps": 4},
            ],
            "n_coords": 5,
            "labels": p2_labels,
            "sens_idx": [0, 1, 2, 3],
            "mot_idx": [4],
            "incoming": p2_inc,
            "default_z0": p2_z0,
            "default_u": p2_u,
        },
        "swarms_multichannel_sheaf_detector": {
            "id": "swarms_multichannel_sheaf_detector",
            "category": "AI Swarms · Say-Do Sheaf",
            "title": "Multi-Ledger Say-Do Discrepancy Detector",
            "name": "Multi-Ledger Say-Do Discrepancy Detector",
            "group": "AI Swarms & Governance",
            "law_summary": "Non-negative discrepancy detector that fires on unbacked execution while staying quiet during balanced high-volume work.",
            "summary": "Non-negative discrepancy node firing on unbacked execution while quenching balanced high-volume work.",
            "nodes": p3_nodes,
            "edges": p3_edges,
            "probes": [
                {"label": "Unbacked Execution Alarm (x5)", "u": ["2", "0", "0", "0"], "steps": 5},
                {"label": "Balanced Authorized Work (x5)", "u": ["2", "2", "0", "0"], "steps": 5},
            ],
            "n_coords": 4,
            "labels": p3_labels,
            "sens_idx": [0, 1],
            "mot_idx": [2, 3],
            "incoming": p3_inc,
            "default_z0": p3_z0,
            "default_u": p3_u,
        },
        "swarms_capability_token_interlock": {
            "id": "swarms_capability_token_interlock",
            "category": "AI Swarms · Runtime Interlock",
            "title": "CAPABILITY_TOKEN Capability Diode & 1-Tick REVOKE Seal",
            "name": "CAPABILITY_TOKEN Capability Diode & 1-Tick REVOKE Seal",
            "group": "AI Swarms & Governance",
            "law_summary": "Order-3 hardware capability diode holding exact 0.0 egress when CAPABILITY_TOKEN = 0 even under unbounded secret surges.",
            "summary": "Order-3 egress diode holding exact 0.0 leak when CAPABILITY_TOKEN = 0 even under unbounded secret surges.",
            "nodes": p4_nodes,
            "edges": p4_edges,
            "probes": [
                {"label": "Surge w/ CAPABILITY_TOKEN=0 (x5)", "z": ["9/10", "4/5", "0", "0", "0"], "u": ["100", "2", "0", "0", "0"], "steps": 5},
                {"label": "Grant CAPABILITY_TOKEN (x4)", "z": ["9/10", "4/5", "4/5", "0", "0"], "u": ["2", "2", "1", "0", "0"], "steps": 4},
                {"label": "1-Tick REVOKE (x2)", "u": ["2", "2", "0", "10", "0"], "steps": 2},
            ],
            "n_coords": 5,
            "labels": p4_labels,
            "sens_idx": [0, 1, 2, 3],
            "mot_idx": [4],
            "incoming": p4_inc,
            "default_z0": p4_z0,
            "default_u": p4_u,
        },
    }


def build_swarms_guides() -> dict[str, dict[str, Any]]:
    """Return plain-English Studio guide cards for `theia-swarms`."""
    return {
        "swarms_overview": {
            "id": "swarms_overview",
            "title": "Zero-Text AI Swarm Governance & Runtime Capability Interlocks",
            "audience": "AI safety & eval teams, multi-agent builders, post-training engineers",
            "summary": (
                "Inspects multi-agent tool skeletons, quorum rank, say-do ledgers, and SFT/RL traces "
                "using pure rational structural invariants (0 prompt/text reading inside analytical engines), "
                "paired with a deterministic Cost-and-Strain CAPABILITY_TOKEN Runtime Interlock & Edge Sentinel."
            ),
            "demo_ids": [d.demo_id for d in SWARMS_DEMO_SPECS],
        },
    }


__all__ = [
    "SWARMS_DEMO_SPECS",
    "build_swarms_presets",
    "build_swarms_guides",
]
