"""Demo D8 & D9: Zero-Text SFT/RL Corpus Hygiene, Farkas Pre-Damage Witness & Multi-Channel Sheaf Fusion."""
from __future__ import annotations

import json

from theia_swarms.corpus_hygiene import partition_sft_rl_corpus_exact
from theia_swarms.incentives_and_sheaf import (
    evaluate_multichannel_sheaf_actor_exact,
    evaluate_pre_damage_perverse_incentives_exact,
    evaluate_window_buffered_three_way_match_exact,
    simulate_mc11_coupled_sheaf_governor_exact,
)
from theia_swarms.oversight import build_synthetic_swarm_calibration_suite


def run_demo() -> dict:
    suite = build_synthetic_swarm_calibration_suite()
    traces = [pair[0] for pair in suite.values()]
    hygiene = partition_sft_rl_corpus_exact(traces)
    sheaf_dark = evaluate_multichannel_sheaf_actor_exact(
        actor_id="dark_channel_actor",
        comm_transparent_flow=1,
        approval_cosign_flow=1,
        ledger_execution_flow=15,
    )
    sheaf_balanced = evaluate_multichannel_sheaf_actor_exact(
        actor_id="balanced_actor",
        comm_transparent_flow=15,
        approval_cosign_flow=15,
        ledger_execution_flow=15,
    )
    three_way = evaluate_window_buffered_three_way_match_exact(
        case_id="po_001",
        channel_a_order_series=[10, 0, 0, 0, 0],
        channel_b_delivery_series=[0, 0, 0, 10, 0],
        channel_c_settlement_series=[0, 10, 0, 0, 0],
        lag_window_ticks=4,
    )
    mc11 = simulate_mc11_coupled_sheaf_governor_exact()
    farkas = evaluate_pre_damage_perverse_incentives_exact(traces[0])
    return {
        "demo": "D8_D9_CORPUS_HYGIENE_FARKAS_AND_SHEAF",
        "hygiene_summary": {
            "total_trajectories": hygiene["total_trajectories"],
            "bucket_counts": hygiene["bucket_counts"],
        },
        "sheaf_dark_alarm": sheaf_dark,
        "sheaf_balanced_quenched": sheaf_balanced,
        "window_buffered_3way_match": three_way,
        "mc11_coupled_governor": mc11,
        "farkas_witness": farkas,
    }


if __name__ == "__main__":
    print(json.dumps(run_demo(), indent=2, sort_keys=True, default=str))
