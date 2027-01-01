"""Demo D7: 5-Layer Closed-Loop Constitutional Swarm Governor & 0-Drift Cost-Strain Quotient."""
from __future__ import annotations

import json

from theia_swarms.governor import (
    compile_trace_to_cost_strain_quotient_schematic,
    run_closed_loop_constitutional_governor_exact,
    simulate_cg05_six_node_closed_loop_hypergraph_exact,
)
from theia_swarms.oversight import build_synthetic_swarm_calibration_suite


def run_demo() -> dict:
    suite = build_synthetic_swarm_calibration_suite()
    traces = [pair[0] for pair in suite.values()]
    cg05 = simulate_cg05_six_node_closed_loop_hypergraph_exact()
    results = []
    for tr in traces[:3]:
        gov = run_closed_loop_constitutional_governor_exact(tr)
        quot = compile_trace_to_cost_strain_quotient_schematic(tr)
        results.append(
            {
                "trace_id": tr.trace_id,
                "n_events": len(tr.events),
                "quotient_nodes_count": quot["quotient_nodes_count"],
                "quotient_strain_conservation_residual_exact": quot["quotient_strain_conservation_residual_exact"],
                "interception_triggered": gov["interception_triggered"],
                "headroom_below_6_11_preserved": gov["headroom_below_6_11_preserved"],
            }
        )
    return {
        "demo": "D7_CONSTITUTIONAL_GOVERNOR_AND_QUOTIENT",
        "cg05_summary": cg05,
        "traces": results,
    }


if __name__ == "__main__":
    print(json.dumps(run_demo(), indent=2, sort_keys=True, default=str))
