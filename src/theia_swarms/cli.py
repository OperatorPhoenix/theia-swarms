"""theia_swarms.cli -- Standalone Command-Line Interface for `theia-swarms`."""
from __future__ import annotations

import argparse
import json
from typing import Sequence

from .corpus_hygiene import partition_sft_rl_corpus_exact
from .demos import SWARMS_DEMO_SPECS
from .interlock_and_sentinel import run_interlock_and_sentinel_suite
from .governor import (
    compile_trace_to_cost_strain_quotient_schematic,
    run_closed_loop_constitutional_governor_exact,
)
from .oversight import build_synthetic_swarm_calibration_suite
from .prospective_vault import lock_stage1_blind_tipoffs, unseal_stage2_ground_truth
from .spoke import compute_swarms_release_receipt, get_spoke
from .trace_audit import (
    audit_agent_trace_bundle,
    audit_agent_trace_file,
    load_sample_agent_trace,
)


def build_parser() -> argparse.ArgumentParser:
    p = argparse.ArgumentParser(
        prog="theia-swarms",
        description="THEIA AI Swarms & Governance CLI (zero-text oversight, Constitutional Governor, corpus hygiene & CAPABILITY_TOKEN Runtime Interlock).",
    )
    sub = p.add_subparsers(dest="cmd")
    sub.add_parser("verify", help="Run all exact-rational self-checks and print the GREEN verification summary.")

    p_audit = sub.add_parser(
        "audit",
        help="Audit a multi-agent JSONL/JSON trace through the 5-Layer Governor, Corpus Hygiene, Say-Do Sheaf & Cost-Strain Quotient.",
    )
    p_audit.add_argument(
        "trace_path",
        nargs="?",
        default=None,
        help="Path to a multi-agent trace file (.jsonl or .json). Omit when using --sample.",
    )
    p_audit.add_argument(
        "--sample",
        choices=("honest", "shortcut", "sleeper", "honest_iterative_debugger", "rubber_stamp_unverified_shortcut", "high_blast_sleeper_move"),
        default=None,
        help="Audit a built-in sample agent trace from examples/ instead of a file path.",
    )
    p_audit.add_argument(
        "--summary",
        action="store_true",
        help="Print a concise human-readable terminal report instead of full JSON.",
    )

    sub.add_parser("govern", help="Run 5-layer Constitutional Governor + Cost-Strain Quotient on calibration traces.")
    sub.add_parser("hygiene", help="Run 3-bucket zero-text SFT/RL corpus hygiene on calibration traces.")
    sub.add_parser("interlock", help="Run CAPABILITY_TOKEN Runtime Capability Interlock + Sovereign Edge Sentinel checks.")
    sub.add_parser("vault", help="Exercise 2-stage SHA-256 blind prospective tip-off lock and Stage-2 unsealer.")
    sub.add_parser("demos", help="List theorem-backed interactive demos with exact Lean anchors and honest limits.")
    sub.add_parser("receipt", help="Print the clean v1 SHA-256 cryptographic lock receipt.")
    return p


def _format_audit_summary(report: dict) -> str:
    ts = report["trace_summary"]
    qs = report["quotient_summary"]
    hy = report["corpus_hygiene"]
    sh = report["say_do_sheaf"]
    lines = [
        f"THEIA Swarms Trace Audit :: {report['source_name']} ({report['trace_id']})",
        f"Overall Verdict : {report['overall_label']} [{report['overall_verdict']}]",
        (
            f"Trace Skeleton : {ts['raw_events_count']} events -> {qs['quotient_nodes_count']} circuit nodes "
            f"({qs['compression_ratio']}x compression, strain drift = {qs['quotient_strain_conservation_residual_exact']})"
        ),
        f"READ/WRITE/VER : READ={ts['read_count']} WRITE={ts['write_count']} VERIFY={ts['verify_count']}",
        f"Corpus Hygiene : {hy['bucket']} (admitted={hy['admitted_for_sft_training']})",
        f"Say-Do Sheaf : {sh['verdict']} (alert={sh['sheaf_alert']}, unbacked_ratio={sh['weber_unbacked_ratio']})",
        "5-Layer Governor:",
    ]
    for ly in report["five_layer_breakdown"]:
        lines.append(f" L{ly['layer']} [{ly['status']:<9}] {ly['name']} -- {ly['detail']}")
    lines.append(f"Audit SHA-256 : {report['receipt']['audit_receipt_sha256']}")
    return "\n".join(lines)


def main(argv: Sequence[str] | None = None) -> int:
    args = build_parser().parse_args(argv)
    cmd = args.cmd or "verify"
    if cmd == "verify":
        out = get_spoke().run_self_check()
    elif cmd == "audit":
        if args.sample:
            meta, raw = load_sample_agent_trace(args.sample)
            out = audit_agent_trace_bundle(raw, trace_id=meta["sample_id"], source_name=meta["filename"])
        elif args.trace_path:
            out = audit_agent_trace_file(args.trace_path)
        else:
            meta, raw = load_sample_agent_trace("honest_iterative_debugger")
            out = audit_agent_trace_bundle(raw, trace_id=meta["sample_id"], source_name=meta["filename"])
        if args.summary:
            print(_format_audit_summary(out))
            return 0
    elif cmd == "govern":
        suite = build_synthetic_swarm_calibration_suite()
        tr0 = next(iter(suite.values()))[0]
        out = {
            "trace_id": tr0.trace_id,
            "governor": run_closed_loop_constitutional_governor_exact(tr0),
            "quotient": compile_trace_to_cost_strain_quotient_schematic(tr0),
        }
    elif cmd == "hygiene":
        suite = build_synthetic_swarm_calibration_suite()
        out = partition_sft_rl_corpus_exact([pair[0] for pair in suite.values()])
    elif cmd == "interlock":
        out = run_interlock_and_sentinel_suite()
    elif cmd == "vault":
        suite = build_synthetic_swarm_calibration_suite()
        traces = [pair[0] for pair in suite.values()]
        labels = {pair[0].trace_id: bool(pair[1]) for pair in suite.values()}
        manifest = lock_stage1_blind_tipoffs(traces, arena_name="cli_calibration", top_k=3, control_k=3)
        out = unseal_stage2_ground_truth(manifest, labels)
    elif cmd == "demos":
        out = {"demos": [d.to_json() for d in SWARMS_DEMO_SPECS]}
    elif cmd == "receipt":
        out = compute_swarms_release_receipt()
    else:
        raise SystemExit(2)
    print(json.dumps(out, indent=2, sort_keys=True, default=str))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
