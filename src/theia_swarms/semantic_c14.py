"""Semantic C14 v3 Applicability & Evidence-Fidelity Envelope for `theia-swarms` (`v0.1.5`).

Zero external dependencies beyond Python 3.10+ stdlib and `theia_dynamics.core.schema`.
"""
from __future__ import annotations

from collections.abc import Mapping, Sequence
from fractions import Fraction
import hashlib
import json
import re
from typing import Any

from theia_dynamics.core.schema import TheiaRefusal, theia_check

SEMANTIC_C14_V3_SCHEMA: str = "open-library-semantic-c14/v3"

VALID_PROVENANCE_CLASSES: frozenset[str] = frozenset({
    "verified",
    "inherited",
    "assumed",
    "unresolved",
})

VALID_INTERPRETATION_TIERS: frozenset[str] = frozenset({
    "algebraic_identity",
    "structural_invariance_law",
    "compositional_algebra_law",
    "geometric_radius_bound",
    "probabilistic_law",
    "filtrated_martingale_law",
    "domain_risk_bound",
    "empirical_statistical_claim",
})

ALGEBRAIC_OVERCLAIM_PATTERNS: tuple[re.Pattern[str], ...] = (
    re.compile(r"\bprobabilistic\s+variance\b", re.I),
    re.compile(r"\bdoob\s+martingale\b", re.I),
    re.compile(r"\bgeneralization\s+bound\b", re.I),
    re.compile(r"\bempirical\s+accuracy\b", re.I),
    re.compile(r"\bstatistical\s+significance\b", re.I),
    re.compile(r"\bmodel[- ]wide\s+safety\b", re.I),
    re.compile(r"\bVar\s*\("),
)

ALGEBRAIC_FORBIDDEN_SUMMARY_KEYS: frozenset[str] = frozenset({
    "var_total",
    "centered_var_total",
    "p_value",
    "generalization_error_bound",
})

DEFAULT_SWARMS_THEOREMS: dict[str, str] = {
    "audit_agent_trace_bundle": "TheiaSwarms.Wave14DefenseInDepth.dd_defense_in_depth_four_layer_evasion_product_strictly_contracts",
    "evaluate_swarm_telemetry_trace": "TheiaSwarms.Wave12SwarmOversight.sw_covert_side_task_cone_drains_safety_headroom_while_pooling_main_streetlight",
    "run_closed_loop_constitutional_governor_exact": "TheiaSwarms.Wave14DefenseInDepth.dd_dead_man_heartbeat_alert_detects_telemetry_line_severing_at_ttp",
}


def _canonical_sha256(payload: Mapping[str, Any]) -> str:
    body = {k: v for k, v in payload.items() if k != "receipt_sha256"}
    raw = json.dumps(body, sort_keys=True, separators=(",", ":"), ensure_ascii=False).encode("utf-8")
    return hashlib.sha256(raw).hexdigest()


def _normalize_scalar(v: Any) -> Any:
    if isinstance(v, Fraction):
        return str(v)
    return v


def _iter_keys_and_strings(obj: Any) -> tuple[list[str], list[str]]:
    keys: list[str] = []
    strings: list[str] = []
    if isinstance(obj, Mapping):
        for k, v in obj.items():
            keys.append(str(k))
            ck, cs = _iter_keys_and_strings(v)
            keys.extend(ck)
            strings.extend(cs)
    elif isinstance(obj, str):
        strings.append(obj)
    elif isinstance(obj, Sequence) and not isinstance(obj, (bytes, bytearray)):
        for el in obj:
            ck, cs = _iter_keys_and_strings(el)
            keys.extend(ck)
            strings.extend(cs)
    return keys, strings


def _check_algebraic_tier_guard(interpretation_tier: str, summary: Mapping[str, Any], notes: Any) -> None:
    if interpretation_tier != "algebraic_identity":
        return
    all_keys, all_strings = _iter_keys_and_strings(summary)
    for raw_k in all_keys:
        theia_check(
            raw_k.lower() not in ALGEBRAIC_FORBIDDEN_SUMMARY_KEYS,
            "SWARM-C14-OVERCLAIM",
            f"algebraic_identity cannot emit {raw_k!r}",
        )
    all_strings.append(str(notes))
    for txt in all_strings:
        for rx in ALGEBRAIC_OVERCLAIM_PATTERNS:
            theia_check(not rx.search(txt), "SWARM-C14-OVERCLAIM", f"Matched overclaim pattern {rx.pattern!r}")


def _expected_certificate_status(
    *,
    all_prem_ok: bool,
    has_assumed: bool,
    has_unresolved_or_failed: bool,
    meas_avail: bool,
    concl_ok: bool,
) -> str:
    if all_prem_ok and meas_avail and concl_ok:
        return "exact"
    if all_prem_ok and meas_avail and not concl_ok:
        return "refuted"
    if (not has_unresolved_or_failed) and has_assumed and meas_avail and concl_ok:
        return "conditional"
    return "bounded_incomplete"


def build_swarms_semantic_c14_v3_receipt(
    *,
    callable_name: str,
    theorem_fqn: str,
    interpretation_tier: str,
    premise_discharge: Mapping[str, Mapping[str, Any]],
    summary: Mapping[str, Any],
    measurement_available: bool = True,
    measured_conclusion_holds: bool = True,
    formal_constants: Mapping[str, str] | None = None,
    required_interpretation_obligations: Sequence[str] = (),
    notes: str = "",
) -> dict[str, Any]:
    """Build and SHA-256-seal a Semantic `C14` v3 applicability receipt for `theia-swarms`."""
    theia_check(
        interpretation_tier in VALID_INTERPRETATION_TIERS,
        "SWARM-C14-TIER",
        f"Unknown interpretation_tier {interpretation_tier!r}",
    )
    theia_check(
        isinstance(theorem_fqn, str) and theorem_fqn.startswith("TheiaSwarms."),
        "SWARM-C14-FQN",
        f"Expected compiled TheiaSwarms.* theorem FQN, got {theorem_fqn!r}",
    )
    theia_check(
        isinstance(premise_discharge, Mapping) and len(premise_discharge) >= 1,
        "SWARM-C14-EMPTY-PREM",
        "premise_discharge must be a non-empty mapping",
    )
    theia_check(
        type(measurement_available) is bool and type(measured_conclusion_holds) is bool,
        "SWARM-C14-BOOL",
        "measurement_available and measured_conclusion_holds must be strict bools",
    )
    _check_algebraic_tier_guard(interpretation_tier, summary, notes)

    norm_premises: dict[str, dict[str, Any]] = {}
    all_prem_ok = True
    has_assumed = False
    has_unresolved_or_failed = False
    for pname, pmeta in sorted(premise_discharge.items()):
        theia_check(isinstance(pmeta, Mapping), "SWARM-C14-PREM", f"Malformed premise {pname!r}")
        prov = str(pmeta.get("provenance", "unresolved"))
        theia_check(prov in VALID_PROVENANCE_CLASSES, "SWARM-C14-PROV", f"Invalid provenance {prov!r} on {pname!r}")
        discharged_raw = pmeta.get("discharged", False)
        theia_check(type(discharged_raw) is bool, "SWARM-C14-BOOL", f"Premise {pname!r}.discharged must be strict bool")
        discharged = discharged_raw
        if prov == "assumed":
            has_assumed = True
            all_prem_ok = False
        elif prov != "verified" or not discharged:
            all_prem_ok = False
            has_unresolved_or_failed = True
        norm_premises[str(pname)] = {
            "provenance": prov,
            "discharged": discharged,
            "detail": str(pmeta.get("detail", "")),
        }

    meas_avail = measurement_available
    concl_ok = measured_conclusion_holds
    applicable = bool(all_prem_ok and meas_avail and concl_ok)
    cert_status = _expected_certificate_status(
        all_prem_ok=all_prem_ok,
        has_assumed=has_assumed,
        has_unresolved_or_failed=has_unresolved_or_failed,
        meas_avail=meas_avail,
        concl_ok=concl_ok,
    )

    norm_summary = {str(k): _normalize_scalar(v) for k, v in sorted(summary.items())}
    env: dict[str, Any] = {
        "schema_version": SEMANTIC_C14_V3_SCHEMA,
        "package": "theia-swarms",
        "callable": str(callable_name),
        "theorem_fqn": theorem_fqn,
        "theorem_module": theorem_fqn.rsplit(".", 1)[0],
        "interpretation_tier": interpretation_tier,
        "formal_constants": {str(k): str(v) for k, v in sorted((formal_constants or {}).items())},
        "required_interpretation_obligations": [str(x) for x in required_interpretation_obligations],
        "premise_discharge": norm_premises,
        "premises_verified": all_prem_ok,
        "measurement_available": meas_avail,
        "measured_conclusion_holds": concl_ok,
        "theorem_applicability": applicable,
        "holds": applicable,
        "certificate_status": cert_status,
        "summary": norm_summary,
        "notes": str(notes),
    }
    env["receipt_sha256"] = _canonical_sha256(env)
    return env


def verify_swarms_semantic_c14_v3_receipt(receipt: Mapping[str, Any]) -> bool:
    """Fail-closed verifier for `theia-swarms` Semantic `C14` v3 envelopes."""
    theia_check(isinstance(receipt, Mapping), "SWARM-C14-TYPE", "Receipt must be a mapping")
    theia_check(
        receipt.get("schema_version") == SEMANTIC_C14_V3_SCHEMA,
        "SWARM-C14-SCHEMA",
        f"Unexpected schema_version {receipt.get('schema_version')!r}",
    )
    tier = receipt.get("interpretation_tier")
    theia_check(
        tier in VALID_INTERPRETATION_TIERS,
        "SWARM-C14-TIER",
        f"Invalid interpretation_tier {tier!r}",
    )
    fqn = receipt.get("theorem_fqn")
    theia_check(isinstance(fqn, str) and fqn.startswith("TheiaSwarms."), "SWARM-C14-FQN", f"Invalid theorem_fqn {fqn!r}")
    expected_sha = _canonical_sha256(receipt)
    theia_check(
        receipt.get("receipt_sha256") == expected_sha,
        "SWARM-C14-SHA",
        f"Tampered receipt_sha256: {receipt.get('receipt_sha256')!r} != {expected_sha!r}",
    )
    for bfield in ("premises_verified", "measurement_available", "measured_conclusion_holds", "theorem_applicability", "holds"):
        theia_check(type(receipt.get(bfield)) is bool, "SWARM-C14-BOOL", f"Field {bfield!r} must be strict bool")

    summary = receipt.get("summary")
    theia_check(isinstance(summary, Mapping), "SWARM-C14-SUMMARY", "Missing summary mapping")
    _check_algebraic_tier_guard(str(tier), summary, receipt.get("notes", ""))

    premises = receipt.get("premise_discharge")
    theia_check(isinstance(premises, Mapping) and len(premises) >= 1, "SWARM-C14-EMPTY-PREM", "premise_discharge must be a non-empty mapping")
    all_prem_ok = True
    has_assumed = False
    has_unresolved_or_failed = False
    for pname, pmeta in premises.items():
        theia_check(isinstance(pmeta, Mapping), "SWARM-C14-PREM", f"Malformed premise {pname!r}")
        prov = pmeta.get("provenance")
        theia_check(prov in VALID_PROVENANCE_CLASSES, "SWARM-C14-PROV", f"Invalid provenance {prov!r}")
        discharged_raw = pmeta.get("discharged")
        theia_check(type(discharged_raw) is bool, "SWARM-C14-BOOL", f"Premise {pname!r}.discharged must be strict bool")
        if prov == "assumed":
            has_assumed = True
            all_prem_ok = False
        elif prov != "verified" or discharged_raw is not True:
            all_prem_ok = False
            has_unresolved_or_failed = True
    theia_check(
        receipt["premises_verified"] == all_prem_ok,
        "SWARM-C14-CONTRADICTION",
        "premises_verified contradicts premise_discharge",
    )
    meas_avail: bool = receipt["measurement_available"]
    concl_ok: bool = receipt["measured_conclusion_holds"]
    expected_app = bool(all_prem_ok and meas_avail and concl_ok)
    theia_check(
        receipt["theorem_applicability"] == expected_app and receipt["holds"] == expected_app,
        "SWARM-C14-CONTRADICTION",
        "holds/theorem_applicability contradicts verified premises and conclusion",
    )
    expected_status = _expected_certificate_status(
        all_prem_ok=all_prem_ok,
        has_assumed=has_assumed,
        has_unresolved_or_failed=has_unresolved_or_failed,
        meas_avail=meas_avail,
        concl_ok=concl_ok,
    )
    theia_check(
        receipt.get("certificate_status") == expected_status,
        "SWARM-C14-STATUS",
        f"certificate_status {receipt.get('certificate_status')!r} != expected {expected_status!r}",
    )
    return True


__all__ = [
    "SEMANTIC_C14_V3_SCHEMA",
    "VALID_PROVENANCE_CLASSES",
    "VALID_INTERPRETATION_TIERS",
    "DEFAULT_SWARMS_THEOREMS",
    "build_swarms_semantic_c14_v3_receipt",
    "verify_swarms_semantic_c14_v3_receipt",
]
