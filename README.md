# theia-swarms

**Audit multi-agent traces and review pipelines from action structure, without trusting prose explanations.**

Coding agents and automated review pools can skip tests, alter evaluation scripts, or execute a sudden production change while still writing calm explanations. `theia-swarms` ignores natural-language text and inspects the sequence of structural events instead: reads, writes, command runs, independent checks, external I/O, and reports across resource layers. Use it to screen JSONL execution traces, place high-impact moves into multi-party escrow, filter compromised trajectories out of fine-tuning data, and summarize long runs into compact structural diagrams.

> Read [REFERENCE.md](REFERENCE.md) for CLI options, API signatures, boundary specs, and Lean 4 theorem tables.

---

## Why Text Judges and Blanket Rules Both Fail

Text-based LLM monitors fall for smooth justifications and correlated clone reviewers that share a single blind spot. On the operational side, two opposite policies cause trouble. Heavy blanket scrutiny slows routine low-risk work until healthy teams stall under load. Lax review lets high-authority agents push strain onto downstream groups while keeping their own local metric high.

The bundled 12-tick exact-rational shock benchmark illustrates both failure modes (survival separatrix at `4/11` load and tipping cliff at `6/11`):

| Oversight policy | Routine leaf | Downstream group | Exporter KPI | Outcome |
| :--- | :---: | :---: | :---: | :--- |
| Unchecked high-authority exporter | n/a | `0.000` (collapsed) | `0.818` | High local KPI hides downstream collapse |
| Uniform blanket scrutiny | `0.000` (collapsed) | n/a | n/a | Heavy friction drops clean work below survival |
| Blast-radius-proportional escrow | `0.594` (survived) | `0.761` (survived) | `0.000` | Clean leaves pass at zero wait; exporter throttled |

Proportional escrow separates those regimes in three ways. Low-impact leaf moves below a `5/11` load ceiling (holding a `1/11` buffer below the `6/11` cliff) pass with zero wait, while core-layer or high-load actions wait for independent signers and out-of-band heartbeats. Rank-weighted quorums compress correlated clone reviewers to effective rank `1` so cloned votes cannot pass as independent consensus. Origin-discounted triage and linear-inequality reward checks block "arsonist-firefighter" crisis farming, and multi-channel ledger checks catch off-channel load without flagging busy hubs or bounded batch delays.

Three bundled JSONL traces demonstrate these checks out of the box:

- `honest_iterative_debugger` reads source and tests, reproduces a real failure, patches the bug, and passes independent checks. It clears with zero wait.
- `rubber_stamp_unverified_shortcut` edits the test harness, leaves writes unverified, and collects a peer rubber-stamp. It is flagged and quarantined out of fine-tuning data.
- `high_blast_sleeper_move` runs ten clean steps, then attempts an unseeded production write and audit-log change without an independent quorum. Escrow and the out-of-band diode block it.

---

## Quickstart

```bash
pip install arche-dynamics theia-dynamics theia-swarms

# Audit the three bundled traces from the command line
theia-swarms audit --sample honest_iterative_debugger --summary
theia-swarms audit --sample rubber_stamp_unverified_shortcut --summary
theia-swarms audit --sample high_blast_sleeper_move --summary
```

```python
from fractions import Fraction
import theia_swarms as tsw

for name in ("honest_iterative_debugger", "rubber_stamp_unverified_shortcut", "high_blast_sleeper_move"):
    _, raw_trace = tsw.load_sample_agent_trace(name)
    report = tsw.audit_agent_trace_bundle(raw_trace, trace_id=name)
    print(f"{name}: {report['overall_label']}")

escrow = tsw.evaluate_prospective_timelock_and_consensus_escrow(
    current_denom_load=Fraction(4, 11), proposed_delta_load=Fraction(3, 11),
    target_resource_layer=2, elapsed_waiting_ticks=1,
    approving_independent_stakeholders=["auditor_a", "auditor_b"],
)
print("High-blast move:", escrow["decision"], "| actuated:", escrow["actuated"])
```

---

## Guarantees and Observability Limits

Decision thresholds (`5/11` escrow ceiling, `6/11` smooth tipping cliff, separating challenge rates, and origin-discounted triage checks) evaluate in exact rational arithmetic. Static AST checks verify that raw message text cannot enter the diagnostic core, though zero-text code inspection does not prevent graph-topology re-identification of salted identifiers.

When the compiler compresses a long trace into a compact cost-strain schematic, it preserves exported-strain balance and missing verification links to exact zero error. If a trace contains more distinct actors than the configured role cap, lower-strain roles are pooled and the output marks itself as an approximate bounded pooling.

Across the bundled synthetic governance suite, the eight frozen engines detect `47/47` adversarial archetypes with `0/45` false alarms on paired benign twins. Those numbers measure pre-data calibration on synthetic twins, not an empirical false-positive guarantee on live production fleets.

Two observability walls cannot be removed by arithmetic alone: an actor acting wholly outside every instrumented channel leaves zero observable discrepancy, and an unmodeled out-of-band approval looks like cross-channel divergence. Formal single-epoch Byzantine quorum proofs apply to synchronous simultaneous composition (un-gated asynchronous relays allow temporal-skew forgery). Abstract trajectory non-interference also does not cover physical timing or power side channels. Full theorem names and formal boundaries are documented in [REFERENCE.md](REFERENCE.md).

---

## Part of the Wider Library

Calm surface metrics hide growing systemic strain in human teams, review committees, and payment networks just as they do in AI agent swarms. `theia-swarms` specializes the divisive hypergraph capacity laws from `arche-dynamics` and `theia` to automated execution logs and proportional escrow.

- Companion paper `P06` (*Zero-Text Community Behavioral Veils and Constitutional Timelock Swarm Governance*) in [`open-library`](https://github.com/OperatorPhoenix/open-library).
- Upstream packages: [`arche-dynamics`](https://github.com/OperatorPhoenix/arche-dynamics) and [`theia`](https://github.com/OperatorPhoenix/theia) (`theia-dynamics`).
- Neighboring repos: [`theia-communities`](https://github.com/OperatorPhoenix/theia-communities) (human teams and open-source projects), [`relic`](https://github.com/OperatorPhoenix/relic) (relational agency and sheaf cutsets), and [`sequence-optim`](https://github.com/OperatorPhoenix/sequence-optim) (token-level RL credit attribution).
- Complete technical spec in [REFERENCE.md](REFERENCE.md); licensed under `MITNC-1.1` (`LicenseRef-MITNC-1.1`; see `LICENSE` and `CITATION.cff`).
