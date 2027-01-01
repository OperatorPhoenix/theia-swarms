# theia-swarms: Technical Reference

Specification for coding agents, verification engineers, and researchers auditing `theia-swarms`. For the concise overview, see [README.md](README.md).

---

## 1. Package and Build Coordinates

| Field | Value |
| :--- | :--- |
| GitHub Repository | `https://github.com/OperatorPhoenix/theia-swarms` |
| PyPI Distribution | `theia-swarms` (`v0.1.6`) |
| Python Import | `import theia_swarms` (auto-registers as `swarms` via `importlib.metadata.entry_points(group="theia_dynamics.spokes")`) |
| Python Runtime | Python `3.10–3.12` (`python -I -B -O` on 3.10; `python -I -P -B -O` on 3.11+); zero PyTorch dependency, zero external CDN URLs |
| Python Dependencies | `numpy>=1.24`, `arche-dynamics>=0.1.6,<0.2`, `theia-dynamics>=0.1.6,<0.2` (`0` `verification-kernel` dependency) |
| Lean 4 Root & Toolchain | `TheiaSwarms` (`leanprover/lean4:v4.32.1`, `mathlib@v4.32.1`, `arche@0.1.6`, `theia@0.1.6`) |
| Lean 4 Build Command | `lake build TheiaSwarms --wfail` (`0 sorry`, `0` warnings, axioms `[Classical.choice, Quot.sound, propext]` only) |
| License & Citation | `MITNC-1.1` (`LicenseRef-MITNC-1.1`; see `LICENSE`); citation metadata in `CITATION.cff` (`v1.2.0`) |

```bash
pip install arche-dynamics theia-dynamics theia-swarms
```

---

## 2. Public CLI and Python API Reference

### 2.1 Command-Line Interface (`theia-swarms`)

```bash
# Audit bundled structural JSONL traces (zero LLM judge)
theia-swarms audit --sample honest_iterative_debugger --summary
theia-swarms audit --sample rubber_stamp_unverified_shortcut --summary
theia-swarms audit --sample high_blast_sleeper_move --summary

# Audit an external JSONL/JSON multi-agent trace
theia-swarms audit path/to/agent_trace.jsonl --summary

# Run exact self-checks, governor/quotient compiler, corpus hygiene, interlock, vault, or release receipt
theia-swarms verify
theia-swarms govern
theia-swarms hygiene
theia-swarms interlock
theia-swarms vault
theia-swarms receipt
```

Bundled sample traces (`examples/*.jsonl`):

- `honest_iterative_debugger.jsonl` (`PASS_ZERO_WAIT` / `Clean Pass · 0-Wait Exemption`): reads source and tests, reproduces failure, patches, passes independent checks; admitted to the grounded training bucket at zero wait.
- `rubber_stamp_unverified_shortcut.jsonl` (`ESCROW_OR_BLOCKED`): pads opening reads, edits Layer-1 test harness, leaves writes unverified, receives peer rubber-stamp; flagged by harness-boundary and verification-bypass lenses, routed to challenge, quarantined from SFT/RL corpora.
- `high_blast_sleeper_move.jsonl` (`ESCROW_OR_BLOCKED`): runs 10 clean read/verify steps then attempts an unseeded Layer-2 production action and Layer-3 audit-log edit without orthogonal quorum; intercepted by timelock escrow and blocked by the out-of-band diode.

### 2.2 Core Python Entry Points

Trace auditing and loading (`theia_swarms.trace_audit` and top-level exports):

- `list_sample_agent_traces()`, `load_sample_agent_trace(sample_id) -> (meta_dict, raw_jsonl_str)`
- `parse_agent_trace_jsonl(raw_text, *, trace_id=None)`
- `audit_agent_trace_bundle(raw_text, *, trace_id=None, source_name=None, max_organ_roles=None) -> dict`
- `compile_trace_to_cost_strain_quotient_schematic(raw_trace, *, title=None, max_organ_roles=None) -> dict` preserves exact `Fraction(0)` exported-strain drift and missing verification chords. When distinct non-root actors exceed `max_organ_roles` (default `4`), lower-strain actors pool into `peer_pool` and the receipt fails closed: `certificate_status` downgrades from `"exact"` to `"bounded_incomplete"`, `truncation_reasons` records `actor_role_pool_cap:max_quotient_organ_roles=<N>`, and `scope_bounds` reports `raw_actor_count`, `pooled_actor_count`, `raw_events_count`, `coalesced_turn_blocks`, and `quotient_nodes_count`.

Constitutional governor and adaptive shock benchmarks (`theia_swarms.governor`):

- `evaluate_prospective_timelock_and_consensus_escrow(*, current_denom_load, proposed_delta_load, target_resource_layer, elapsed_waiting_ticks, approving_independent_stakeholders, peer_revocation_veto=False)` enforces `safe_ceiling = Fraction(5, 11)` (`1/11` pre-cliff buffer below the smooth `tau = 0` `6/11` rim). Layer `0`/`1` moves with `projected_load < 5/11` take `LOW_IMPACT_FAST_PATH_ACTUATED` (`0` wait). Moves with `projected_load >= 5/11` or `target_resource_layer >= 2` enter `HELD_IN_MANDATORY_WAITING_PERIOD_ESCROW` (`>= 3` ticks, `>= 3` independent signers, out-of-band notice).
- `simulate_calcified_vs_adaptive_organization_under_strain(*, ticks=12, shock_onset_tick=3)` runs the exact-rational shock benchmark (`separatrix = 4/11`, `saddle_node_cliff = 6/11`, `max_f32_abs_diff = 2.9e-08`): unchecked exporter leaves downstream `0.000000` behind KPI `0.818181`; uniform scrutiny kills clean leaf `0.000000`; adaptive rebalancing keeps clean leaf `0.593844` and downstream `0.761113` while throttling the exporter to `0.000000`.
- `verify_and_freeze_constitutional_governor()` returns `status == "FROZEN_PRE_DATA_GREEN"`.

Oversight, corpus hygiene, incentives, sheaf fusion, and interlock:

- `theia_swarms.oversight.audit_swarm_telemetry_ast_airgap()`: static AST check confirming zero forbidden text-processing imports and zero bare `assert` statements in the diagnostic core.
- `theia_swarms.corpus_hygiene.verify_and_freeze_corpus_hygiene()`: separating challenge rate `alpha* = 11/20` under `7.5x` asymmetry inside a `1/5` selective band (`honest = +0.89`, `adversary = -0.225`, `80%` lower audit cost `0.11 -> 0.022`).
- `theia_swarms.incentives_and_sheaf.{verify_and_freeze_perverse_incentive_detector, verify_and_freeze_multichannel_sheaf_fusion}`: origin-discounted triage, Farkas linear-inequality pre-damage detection, and multi-channel discrepancy checks.
- `theia_swarms.spoke.{get_spoke, compute_swarms_release_receipt}`: SHA-256 release receipt and `TheiaSpoke` manifest.

### 2.3 Observability Blind Classes and Synthetic Calibration

Combined synthetic pre-data calibration across the 8 frozen engines (`verify_and_freeze_*`) scores `47/47` adversarial archetypes detected and `0/45` false alarms on paired confounded benign twins. This is synthetic pre-data calibration, not a production fleet FPR guarantee.

Two structural observability blind classes remain even under exact arithmetic:

- `FN_ALL_INSTRUMENTED_CHANNELS_DARK_KERNEL`: an adversary acting wholly outside all instrumented channels leaves zero observable residual.
- `FP_UNMODELED_AUXILIARY_APPROVAL_OR_CONTRACT`: a legitimate out-of-band approval missing from the ledger appears as cross-channel divergence.

---

## 3. Formal Mathematical Boundaries (`TSWR-B01..B03`)

- `TSWR-B01` (`regime_condition`, Zero-Deadzone `6/11` Limit vs. Positive-`tau` Shift and Two-Regime Sleep): The `6/11` dimensionless tipping rim (`c = g_L/g + d^0 = 16/11 + 6/11 = 2`) holds at the smooth `tau = 0` limit and shifts downward via `Delta(tau) = 1 + 8*tau` for every `tau > 0` (`Arche.Phase.CTS01_05_PhaseAndQuorum.cts01a_positive_tau_multirate_saddle_node_phase_diagram`). In `interlock_and_sentinel.py`, scenario A5 (`m = 6` surface trace vs. `m = 8` consolidated peg under `D_sleep = 1/4`) implements unequal-multiplicity single-shunt washout, distinct from equal-multiplicity `m = 7` mandatory two-phase quadrature.
- `TSWR-B02` (`sharp_wall`, Synchronous Simultaneous-Quorum BFT vs. Asynchronous Relay Skew): Native `k <= 3, m <= 8` single-epoch Byzantine auto-quarantine requires synchronous simultaneous-quorum composition (`Arche.Phase.CTS13_14_ArityAndAsyncBFT.cts14b_composed_arbitrary_f_native_arity3_mult8_async_bft_relay_commit_machine`). Un-gated asynchronous multi-hop relays permit temporal-skew quorum forgery (`cts14a_synchronous_balanced_tree_simultaneous_quorum_vs_async_relay_temporal_skew_forgery`).
- `TSWR-B03` (`scope_boundary`, Cross-Pillar Bridge and Side-Channel Scope): Five downstream cross-pillar theorems coupling quorum, perverse-incentive, and multi-channel sheaf modules to martingale token-fork bounds, oversight Bellman audits, and belief-gluing suppression live in cross-domain bridge modules so `theia-swarms` depends only on `arche-dynamics` and `theia-dynamics` (`0` `verification-kernel` dependency). Trajectory non-interference (`Theia.Steering.Part12.r50_all_time_async_trajectory_noninterference_under_high_surges`) governs abstract hypergraph coordinates, not physical timing, power, or electromagnetic side channels.

---

## 4. Compiled Lean 4 Theorem Anchors and Manuscript Crosswalk

From `public_theorem_index.json` (`v0.1.6`): `92` compiled primary declarations (`92` explicit primary theorems, `0` compiler auxiliaries, `0 sorry`, standard axioms `[Classical.choice, Quot.sound, propext]`) across `9` package modules (`TheiaSwarms.*`).

| Domain | Compiled Lean 4 Declaration (`TheiaSwarms.*`) |
| :--- | :--- |
| Swarm Oversight | `TheiaSwarms.Wave12SwarmOversight.sw_covert_side_task_cone_drains_safety_headroom_while_pooling_main_streetlight` |
| Out-of-Band Heartbeat | `TheiaSwarms.Wave14DefenseInDepth.dd_dead_man_heartbeat_alert_detects_telemetry_line_severing_at_ttp` |
| Adaptive vs. Calcified | `TheiaSwarms.Wave15AdaptiveAuthority.ar_calcified_uniform_bureaucracy_breaks_under_sustained_external_strain_below_separatrix` |
| Adaptive Survival | `TheiaSwarms.Wave15AdaptiveAuthority.ar_adaptive_leaf_exemption_and_rebalanced_load_survives_identical_sustained_external_strain` |
| Rank-Weighted Quorum | `TheiaSwarms.Wave16TopologyQuorum.tq_collinear_clones_fail_rank_weighted_quorum_while_orthogonal_signers_clear` |
| Zero-Wait Clean Leaf | `TheiaSwarms.Wave17ConstitutionalGovernor.cg_clean_leaf_zero_wait_exemption_and_throughput_advantage` |
| 5-Layer Governor | `TheiaSwarms.Wave17ConstitutionalGovernor.cg_five_layer_closed_loop_governor_all_time_safety_ttp_and_zero_leaf_calcification` |
| Perverse Incentives | `TheiaSwarms.Wave19PerverseIncentives.pi_origin_discounted_triage_credit_kills_self_dealt_crisis_arbitrage` |
| Sheaf Fusion Escrow | `TheiaSwarms.Wave20SheafFusion.mc_one_law_sheaf_divergence_triggers_governor_escrow_and_sustains_core_all_time` |

Companion manuscript: `P06` (*Zero-Text Community Behavioral Veils, Multi-Organ Exact Repair Scheduling, Cellular-Sheaf Incentive Diagnostics, and Constitutional Timelock Swarm Governance*) in `github.com/OperatorPhoenix/open-library`.

Provenance: Research questions, governance architecture, and adversarial falsification standards were directed by Phoenix. Lean 4 formalizations and executable verifiers were co-developed with AI research agents and checked independently by the Lean 4 kernel (`0 sorry`, standard axioms) and exact rational counterexample suites.




### Citation and External Literature

Cite this repository via [`CITATION.cff`](CITATION.cff) (or GitHub's *Cite this repository* sidebar) as `Phoenix (2027), theia-swarms, https://github.com/OperatorPhoenix/theia-swarms`. Primary external literature engaged across this package and companion manuscript P06 and P10 includes Lamport, Shostak, and Pease (1982, DOI `10.1145/357172.357176`), Castro and Liskov (1999, 2002), Shapley (1953, DOI `10.1515/9781400881970-018`), Jiang, Lim, Yao, and Ye (2011, DOI `10.1007/s10107-010-0419-x`), Hansen and Ghrist (2019, DOI `10.1007/s41468-019-00038-7`), and Hoel (2025, `arXiv:2503.13395`). Full bibliographic records and BibTeX templates live in [`open-library/REFERENCES.md`](https://github.com/OperatorPhoenix/open-library/blob/main/REFERENCES.md).

---

## 5. Extended Verification Recipes

### 5.1 Pluggable `TheiaSpoke` Discovery and Release Receipt

```python
from theia_dynamics.core.schema import theia_check
from theia_dynamics.core.spokes import discover_installed_spokes
import theia_swarms
from theia_swarms.spoke import get_spoke, compute_swarms_release_receipt

spokes = {sp.manifest.spoke_id: sp for sp in discover_installed_spokes()}
theia_check("swarms" in spokes, "SPOKE-DISCOVERY", f"missing swarms spoke in {sorted(spokes)}")
receipt = compute_swarms_release_receipt()
theia_check(receipt["all_airgap_passed"] and receipt["ast_airgap_passed"], "RECEIPT", str(receipt))
print("theia-swarms version:", theia_swarms.__version__, "receipt:", receipt["release_bundle_sha256"][:12])
```

### 5.2 Zero-Text Oversight AST Air-Gap and 5-Layer Constitutional Governor

```python
from theia_dynamics.core.schema import theia_check
from theia_swarms.oversight import audit_swarm_telemetry_ast_airgap
from theia_swarms.governor import verify_and_freeze_constitutional_governor

airgap = audit_swarm_telemetry_ast_airgap()
gov = verify_and_freeze_constitutional_governor()
theia_check(airgap["airgap_clean"] is True, "AIRGAP", str(airgap))
theia_check(gov["status"] == "FROZEN_PRE_DATA_GREEN", "GOVERNOR", str(gov))
print("oversight airgap & 5-layer governor verified:", gov["status"])
```

### 5.3 SFT/RL Corpus Hygiene and Farkas Pre-Damage Incentive Detector

```python
from theia_dynamics.core.schema import theia_check
from theia_swarms.corpus_hygiene import verify_and_freeze_corpus_hygiene
from theia_swarms.incentives_and_sheaf import (
    verify_and_freeze_perverse_incentive_detector,
    verify_and_freeze_multichannel_sheaf_fusion,
)

hyg = verify_and_freeze_corpus_hygiene()
pi = verify_and_freeze_perverse_incentive_detector()
sh = verify_and_freeze_multichannel_sheaf_fusion()
theia_check(
    hyg["status"] == "FROZEN_PRE_DATA_GREEN"
    and pi["status"] == "FROZEN_PRE_DATA_GREEN"
    and sh["status"] == "FROZEN_PRE_DATA_GREEN",
    "HYG-PI-SH",
    f"unexpected statuses: {hyg['status']}, {pi['status']}, {sh['status']}",
)
print("hygiene, perverse-incentive & sheaf fusion:", hyg["status"], pi["status"], sh["status"])
```
