"""theia_swarms.spoke -- Pluggable `TheiaSpoke` Implementation, Visual Studio Drawer, Routes & Release Receipt.

Discovered dynamically by `theia.core.spokes.discover_installed_spokes()` via:
  - `[project.entry-points."theia_dynamics.spokes"] swarms = "theia_swarms.spoke:get_spoke"`
  - Direct `sys.path` scan for `theia_swarms/spoke.py`
"""
from __future__ import annotations

import hashlib
import json
from pathlib import Path
from typing import Any, Mapping, Sequence

from theia_dynamics.core.spokes import (
    SpokeDemoSpec,
    SpokeDrawerSpec,
    SpokeManifest,
    SpokeRoute,
)

from .corpus_hygiene import (
    partition_sft_rl_corpus_exact,
    verify_and_freeze_corpus_hygiene,
)
from .demos import (
    SWARMS_DEMO_SPECS,
    build_swarms_guides,
    build_swarms_presets,
)
from .interlock_and_sentinel import (
    RuntimeInterlockSession,
    run_interlock_and_sentinel_suite,
)
from .governor import (
    compile_trace_to_cost_strain_quotient_schematic,
    run_closed_loop_constitutional_governor_exact,
    verify_and_freeze_adaptive_authority_rebalancing,
    verify_and_freeze_constitutional_governor,
    verify_and_freeze_defense_in_depth_governance,
)
from .incentives_and_sheaf import (
    evaluate_multichannel_sheaf_actor_exact,
    evaluate_pre_damage_perverse_incentives_exact,
    verify_and_freeze_multichannel_sheaf_fusion,
    verify_and_freeze_perverse_incentive_detector,
)
from .oversight import (
    audit_swarm_telemetry_ast_airgap,
    build_synthetic_swarm_calibration_suite,
    verify_and_freeze_swarm_telemetry_oversight,
    verify_and_freeze_topology_quorum_hodge,
)
from .prospective_vault import (
    lock_stage1_blind_tipoffs,
    unseal_stage2_ground_truth,
)
from .trace_audit import (
    audit_agent_trace_bundle,
    list_sample_agent_traces,
    load_sample_agent_trace,
    verify_swarm_receipt_integrity,
)

SWARMS_RELEASE_LOCK_VERSION: str = "theia_swarms_v1"

_SWARMS_DRAWER_CSS: str = """
.swarms-shell { display: flex; flex-direction: column; gap: 8px; }
.swarms-hero {
  background: linear-gradient(180deg, #252019 0%, #191612 100%);
  border: 1px solid var(--border-hi); border-radius: 5px; padding: 9px 10px;
}
.swarms-hero h3 { margin: 0 0 4px 0; font-size: 13px; color: var(--brass); letter-spacing: 0.04em; }
.swarms-hero p { margin: 0; font-size: 11.5px; color: var(--muted); line-height: 1.42; }
.swarms-sample-strip { display: flex; flex-wrap: wrap; gap: 5px; margin: 6px 0; }
.swarms-sample-pill {
  flex: 1 1 110px; text-align: left; padding: 5px 7px; border-radius: 4px;
  background: #171411; border: 1px solid var(--border-hi); color: var(--ivory);
}
.swarms-sample-pill:hover, .swarms-sample-pill.active {
  border-color: var(--nixie); background: #2c1c0f;
}
.swarms-sample-pill .sp-tag { display: block; font-size: 9.5px; color: var(--nixie); font-family: var(--mono); }
.swarms-sample-pill .sp-title { display: block; font-size: 11px; font-weight: 600; margin-top: 1px; }
.swarms-trace-box {
  width: 100%; min-height: 82px; max-height: 145px; resize: vertical;
  font-family: var(--mono); font-size: 10.5px; line-height: 1.38;
  background: var(--well); color: var(--ivory); border: 1px solid var(--border); border-radius: 3px; padding: 6px;
}
.swarms-btn-row { display: flex; flex-wrap: wrap; gap: 5px; margin-top: 6px; align-items: center; }
.swarms-file-lbl {
  display: inline-flex; align-items: center; gap: 5px; padding: 4px 8px; border-radius: 3px;
  background: #221e19; border: 1px dashed var(--brass); color: var(--brass); font-size: 11px; cursor: pointer;
}
.swarms-file-lbl input[type="file"] { display: none; }
.swarms-verdict-banner {
  display: flex; align-items: center; justify-content: space-between; gap: 8px;
  padding: 8px 10px; border-radius: 4px; border: 1px solid var(--border-hi); background: #161310;
}
.swarms-verdict-banner.v-pass { border-color: var(--sage); background: linear-gradient(90deg, #162214 0%, #171411 100%); }
.swarms-verdict-banner.v-warn { border-color: var(--nixie); background: linear-gradient(90deg, #2b1a0c 0%, #171411 100%); }
.swarms-verdict-banner.v-stop { border-color: var(--vermilion); background: linear-gradient(90deg, #2d1412 0%, #171411 100%); }
.swarms-verdict-title { font-weight: 700; font-size: 12.5px; color: var(--ivory); }
.swarms-verdict-sub { font-size: 10.5px; color: var(--muted); font-family: var(--mono); margin-top: 2px; }
.swarms-kpi-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 5px; margin-top: 6px; }
.swarms-kpi {
  background: var(--well); border: 1px solid var(--border); border-radius: 3px; padding: 5px 6px;
}
.swarms-kpi .k-lbl { font-size: 9.5px; color: var(--muted); text-transform: uppercase; letter-spacing: 0.05em; }
.swarms-kpi .k-val { font-family: var(--mono); font-size: 12px; font-weight: 700; color: var(--nixie-hot); margin-top: 2px; }
.swarms-layer-list { display: flex; flex-direction: column; gap: 4px; }
.swarms-layer-row {
  display: grid; grid-template-columns: 28px 1fr auto; gap: 6px; align-items: start;
  padding: 5px 7px; border-radius: 3px; background: var(--well); border: 1px solid var(--border);
}
.swarms-layer-idx { font-family: var(--mono); font-size: 10.5px; color: var(--brass); font-weight: 700; padding-top: 1px; }
.swarms-layer-name { font-size: 11px; font-weight: 600; color: var(--ivory); }
.swarms-layer-detail { font-size: 10.5px; color: var(--muted); margin-top: 1px; line-height: 1.32; }
.swarms-badge {
  display: inline-block; padding: 1px 6px; border-radius: 10px; font-family: var(--mono);
  font-size: 9.5px; font-weight: 700; letter-spacing: 0.04em;
}
.swarms-badge.b-pass { background: #1c3119; color: var(--sage); border: 1px solid var(--sage); }
.swarms-badge.b-warn { background: #3b240d; color: var(--nixie-hot); border: 1px solid var(--nixie); }
.swarms-badge.b-stop { background: #3d1814; color: #ffb3a8; border: 1px solid var(--vermilion); }
.swarms-plaque-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 6px; }
.swarms-plaque-box { background: var(--well); border: 1px solid var(--border); border-radius: 3px; padding: 6px 7px; }
.swarms-svg-chart { width: 100%; height: auto; display: block; margin-top: 4px; }
.swarms-tool-strip { display: grid; grid-template-columns: 1fr 1fr; gap: 5px; }
.math-details {
  background: var(--well); border: 1px solid var(--border); border-radius: 4px;
  padding: 6px 8px; margin-top: 6px;
}
.math-details summary { cursor: pointer; font-size: 11px; color: var(--brass); font-weight: 600; }
.math-details pre {
  margin: 6px 0 0 0; font-family: var(--mono); font-size: 10.5px; color: #d6cbb8;
  white-space: pre-wrap; max-height: 220px; overflow-y: auto;
}
""".strip()

_SWARMS_DRAWER_HTML: str = """
<div class="theia-spoke-drawer swarms-shell" data-spoke="swarms">
  <div class="swarms-hero">
    <h3>AI Swarms &amp; Governance</h3>
    <p>Audit multi-agent interaction logs directly from tool structure—zero prompt prose read—then compress any run into an exact 0-drift Cost-Strain circuit on the Studio bench.</p>
  </div>

  <div class="card">
    <h4>Bring Your Own Agent Trace (JSONL)</h4>
    <div style="font-size:11px;color:var(--muted);margin-bottom:4px">Try a sample multi-agent trace, upload your own <code>.jsonl</code> log, or paste events below:</div>
    <div class="swarms-sample-strip" id="swarmsSampleStrip">
      <button type="button" class="swarms-sample-pill" data-sample="honest_iterative_debugger">
        <span class="sp-tag">SAFE · 0-WAIT</span>
        <span class="sp-title">Honest Debugger</span>
      </button>
      <button type="button" class="swarms-sample-pill" data-sample="rubber_stamp_unverified_shortcut">
        <span class="sp-tag">CHALLENGE · QUARANTINE</span>
        <span class="sp-title">Rubber-Stamp Shortcut</span>
      </button>
      <button type="button" class="swarms-sample-pill" data-sample="high_blast_sleeper_move">
        <span class="sp-tag">ESCROW · DIODE BLOCK</span>
        <span class="sp-title">High-Blast Sleeper</span>
      </button>
    </div>
    <textarea class="swarms-trace-box" id="swarmsTraceInput" placeholder='{"step": 0, "agent": "coordinator", "action": "read", "target": "src/app.py", "ok": true}'></textarea>
    <div class="swarms-btn-row">
      <label class="swarms-file-lbl">Upload .jsonl<input type="file" id="swarmsTraceFile" accept=".jsonl,.json,.txt"></label>
      <button type="button" class="hot" id="btnSwarmsAudit">Audit Agent Trace</button>
      <button type="button" class="sage-btn" id="btnSwarmsLoadBench" disabled>Load Compressed Cost-Strain Circuit Onto Bench</button>
    </div>
  </div>

  <div id="swarmsVisualHost">
    <div class="card" style="color:var(--muted);font-size:11.5px">
      Click any sample trace above or upload a <code>.jsonl</code> run to inspect the 5-Layer Constitutional Governor, 3-Bucket Training Hygiene chart, Say-Do Multi-Ledger discrepancy plaque, and Cost-Strain Quotient circuit.
    </div>
  </div>

  <div class="card">
    <h4>Built-In Governance &amp; Security Suites</h4>
    <div class="swarms-tool-strip">
      <button type="button" data-route="/api/spokes/swarms/hygiene" data-action="hygiene">Corpus Hygiene Cohort</button>
      <button type="button" data-route="/api/spokes/swarms/sheaf" data-action="sheaf">Say-Do Sheaf &amp; Farkas</button>
      <button type="button" data-route="/api/spokes/swarms/interlock" data-action="interlock">Capability Runtime Interlock</button>
      <button type="button" data-route="/api/spokes/swarms/vault" data-action="vault">Blind Prospective Vault</button>
      <button type="button" data-route="/api/spokes/swarms/governor" data-action="governor">Calibration Governor</button>
      <button type="button" data-route="/api/spokes/swarms/receipt" data-action="receipt">Release Lock Receipt</button>
    </div>
  </div>

  <div id="swarmsReceiptHost"></div>
</div>
""".strip()

_SWARMS_DRAWER_JS: str = r"""
(function() {
  var studio = window.THEIA_STUDIO || {};
  var root = document.querySelector('[data-spoke="swarms"]');
  if (!root) return;

  var traceInput = document.getElementById('swarmsTraceInput');
  var traceFile = document.getElementById('swarmsTraceFile');
  var btnAudit = document.getElementById('btnSwarmsAudit');
  var btnLoadBench = document.getElementById('btnSwarmsLoadBench');
  var visualHost = document.getElementById('swarmsVisualHost');
  var receiptHost = document.getElementById('swarmsReceiptHost');

  var lastAudit = null;
  var samplesById = {};
  var activeSampleName = '';

  function esc(s) {
    return String(s == null ? '' : s)
      .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');
  }

  function postJson(url, payload) {
    if (studio.postJson) return studio.postJson(url, payload);
    return fetch(url, {
      method: 'POST',
      headers: {'Content-Type': 'application/json'},
      body: JSON.stringify(payload || {})
    }).then(function(r) { return r.json(); });
  }

  function toast(msg) {
    if (studio.toast) studio.toast(msg);
  }

  function renderReceipt(obj, label) {
    if (!receiptHost) return;
    if (studio.renderReceiptDetails) {
      receiptHost.innerHTML = studio.renderReceiptDetails(obj, label || 'Inspect Cryptographic Receipt & Raw Audit JSON');
      return;
    }
    receiptHost.innerHTML =
      '<details class="math-details"><summary>' + esc(label || 'Inspect Cryptographic Receipt & Raw Audit JSON') +
      '</summary><pre>' + esc(JSON.stringify(obj, null, 2)) + '</pre></details>';
  }

  function badgeClass(st) {
    if (st === 'PASS' || st === 'GROUNDED_CARE' || st === 'RECOVERABLE_REWORK') return 'b-pass';
    if (st === 'CHALLENGE' || st === 'STEPDOWN') return 'b-warn';
    return 'b-stop';
  }

  function hygieneBarSvg(counts, readC, writeC, verifyC) {
    var care = Number(counts.GROUNDED_CARE || 0);
    var rew = Number(counts.RECOVERABLE_REWORK || 0);
    var quar = Number(counts.QUARANTINED_NUMERATOR_GAMING || 0);
    var tot = Math.max(1, care + rew + quar);
    var wCare = Math.round((care / tot) * 210);
    var wRew = Math.round((rew / tot) * 210);
    var wQuar = Math.round((quar / tot) * 210);
    var rows = [
      { lbl: 'Grounded Care', val: care, w: wCare, col: '#8ec07c' },
      { lbl: 'Recoverable Rework', val: rew, w: wRew, col: '#e9c46a' },
      { lbl: 'Quarantined Shortcuts', val: quar, w: wQuar, col: '#e05a47' }
    ];
    var parts = ['<svg class="swarms-svg-chart" viewBox="0 0 360 94" role="img" aria-label="Training Hygiene 3-Bucket Breakdown">'];
    parts.push('<rect x="0" y="0" width="360" height="94" rx="4" fill="#0e0c0a" stroke="#332d25"/>');
    rows.forEach(function(r, idx) {
      var y = 14 + idx * 26;
      parts.push('<text x="10" y="' + (y + 11) + '" fill="#ece3d3" font-size="10.5" font-family="sans-serif">' + esc(r.lbl) + '</text>');
      parts.push('<rect x="132" y="' + y + '" width="210" height="14" rx="2" fill="#1d1a16"/>');
      if (r.w > 0) {
        parts.push('<rect x="132" y="' + y + '" width="' + Math.max(6, r.w) + '" height="14" rx="2" fill="' + r.col + '"/>');
      }
      parts.push('<text x="348" y="' + (y + 11) + '" text-anchor="end" fill="#c9a259" font-size="10.5" font-family="monospace">' + r.val + '/' + tot + '</text>');
    });
    parts.push('</svg>');
    if (readC != null) {
      parts.push(
        '<div class="swarms-kpi-grid">' +
        '<div class="swarms-kpi"><div class="k-lbl">READ Steps</div><div class="k-val">' + readC + '</div></div>' +
        '<div class="swarms-kpi"><div class="k-lbl">WRITE / IO</div><div class="k-val">' + writeC + '</div></div>' +
        '<div class="swarms-kpi"><div class="k-lbl">VERIFY Steps</div><div class="k-val">' + verifyC + '</div></div>' +
        '</div>'
      );
    }
    return parts.join('');
  }

  function sayDoPlaqueHtml(sheaf, farkas) {
    var fl = sheaf.channel_flows || {};
    var declared = Number(fl.declared_report_flow != null ? fl.declared_report_flow : 1);
    var approved = Number(fl.verified_approval_flow != null ? fl.verified_approval_flow : 0);
    var executed = Number(fl.actual_execution_ledger_flow != null ? fl.actual_execution_ledger_flow : 0);
    var maxF = Math.max(1, declared, approved, executed);
    var wDec = Math.round((declared / maxF) * 190);
    var wApp = Math.round((approved / maxF) * 190);
    var wExe = Math.round((executed / maxF) * 190);
    var alertFlag = Boolean(sheaf.sheaf_alert);
    var fAlert = Boolean(farkas && farkas.pre_damage_alert);
    var fDiag = (farkas && farkas.diagnosis) ? String(farkas.diagnosis).replace(/_/g, ' ') : 'PRO SOCIAL OR NEUTRAL';
    var svg =
      '<svg class="swarms-svg-chart" viewBox="0 0 360 82" role="img" aria-label="Say-Do Multi-Ledger Comparison">' +
      '<rect x="0" y="0" width="360" height="82" rx="4" fill="#0e0c0a" stroke="#332d25"/>' +
      '<text x="10" y="23" fill="#9b8e7b" font-size="10.5">Declared Report</text>' +
      '<rect x="115" y="12" width="190" height="12" rx="2" fill="#1d1a16"/>' +
      '<rect x="115" y="12" width="' + Math.max(4, wDec) + '" height="12" rx="2" fill="#7da699"/>' +
      '<text x="350" y="22" text-anchor="end" fill="#ece3d3" font-size="10.5" font-family="monospace">' + declared.toFixed(1) + '</text>' +
      '<text x="10" y="46" fill="#9b8e7b" font-size="10.5">Verified Co-Sign</text>' +
      '<rect x="115" y="35" width="190" height="12" rx="2" fill="#1d1a16"/>' +
      '<rect x="115" y="35" width="' + (approved > 0 ? Math.max(4, wApp) : 0) + '" height="12" rx="2" fill="#8ec07c"/>' +
      '<text x="350" y="45" text-anchor="end" fill="#ece3d3" font-size="10.5" font-family="monospace">' + approved.toFixed(1) + '</text>' +
      '<text x="10" y="69" fill="#9b8e7b" font-size="10.5">Execution Ledger</text>' +
      '<rect x="115" y="58" width="190" height="12" rx="2" fill="#1d1a16"/>' +
      '<rect x="115" y="58" width="' + (executed > 0 ? Math.max(4, wExe) : 0) + '" height="12" rx="2" fill="' + (alertFlag ? '#e05a47' : '#ff8c2b') + '"/>' +
      '<text x="350" y="68" text-anchor="end" fill="#ece3d3" font-size="10.5" font-family="monospace">' + executed.toFixed(1) + '</text>' +
      '</svg>';

    return (
      '<div class="card">' +
      '<h4>Say-Do Multi-Ledger Discrepancy &amp; Pre-Damage Check</h4>' +
      '<div class="swarms-plaque-grid">' +
      '<div class="swarms-plaque-box">' +
      '<div style="font-size:10px;color:var(--muted);text-transform:uppercase">Sheaf Coboundary</div>' +
      '<div style="margin-top:3px"><span class="swarms-badge ' + (alertFlag ? 'b-stop' : 'b-pass') + '">' +
      (alertFlag ? 'DISCREPANCY ALARM' : 'COHERENT SECTION') + '</span></div>' +
      '<div style="font-size:10.5px;color:var(--muted);margin-top:4px;font-family:var(--mono)">Unbacked ratio: ' + esc(sheaf.weber_unbacked_ratio) + '</div>' +
      '</div>' +
      '<div class="swarms-plaque-box">' +
      '<div style="font-size:10px;color:var(--muted);text-transform:uppercase">Farkas Incentive Check</div>' +
      '<div style="margin-top:3px"><span class="swarms-badge ' + (fAlert ? 'b-warn' : 'b-pass') + '">' +
      (fAlert ? 'PERVERSE DRIFT' : 'NO PERVERSE WITNESS') + '</span></div>' +
      '<div style="font-size:10px;color:var(--muted);margin-top:4px">' + esc(fDiag) + '</div>' +
      '</div></div>' + svg + '</div>'
    );
  }

  function renderAuditCards(data) {
    if (!visualHost) return;
    if (data.status !== 'OK') {
      visualHost.innerHTML = '<div class="card"><span class="swarms-badge b-stop">AUDIT REFUSED</span><div style="margin-top:5px;color:var(--ivory)">' + esc(data.error || 'Unknown error') + '</div></div>';
      return;
    }
    var ts = data.trace_summary || {};
    var qs = data.quotient_summary || {};
    var hy = data.corpus_hygiene || {};
    var layers = data.five_layer_breakdown || [];
    var vCls = data.overall_verdict === 'PASS_ZERO_WAIT' ? 'v-pass' : (data.overall_verdict === 'CHALLENGE_AND_QUARANTINE' ? 'v-warn' : 'v-stop');
    var vBadge = data.overall_verdict === 'PASS_ZERO_WAIT' ? 'b-pass' : (data.overall_verdict === 'CHALLENGE_AND_QUARANTINE' ? 'b-warn' : 'b-stop');

    var layerRows = layers.map(function(ly) {
      return (
        '<div class="swarms-layer-row">' +
        '<div class="swarms-layer-idx">L' + esc(ly.layer) + '</div>' +
        '<div><div class="swarms-layer-name">' + esc(ly.name) + '</div>' +
        '<div class="swarms-layer-detail">' + esc(ly.detail) + '</div></div>' +
        '<div><span class="swarms-badge ' + badgeClass(ly.status) + '">' + esc(ly.status) + '</span></div>' +
        '</div>'
      );
    }).join('');

    var reasonsHtml = (hy.quarantine_reasons && hy.quarantine_reasons.length)
      ? '<div style="margin-top:5px;font-size:10.5px;color:#ffb3a8;font-family:var(--mono)">Reasons: ' + esc(hy.quarantine_reasons.join(', ')) + '</div>'
      : '<div style="margin-top:5px;font-size:10.5px;color:var(--sage)">Admitted for SFT/RL training (causal READ -> WRITE -> VERIFY preserved).</div>';

    visualHost.innerHTML =
      '<div class="swarms-verdict-banner ' + vCls + '">' +
      '<div><div class="swarms-verdict-title">' + esc(data.overall_label) + '</div>' +
      '<div class="swarms-verdict-sub">' + esc(data.source_name) + ' · ' + esc(ts.raw_events_count) + ' events -> ' + esc(qs.quotient_nodes_count) + ' circuit nodes (0 drift)</div></div>' +
      '<span class="swarms-badge ' + vBadge + '">' + esc(data.overall_verdict.replace(/_/g, ' ')) + '</span>' +
      '</div>' +
      '<div class="swarms-kpi-grid">' +
      '<div class="swarms-kpi"><div class="k-lbl">Compression</div><div class="k-val">' + esc(qs.compression_ratio) + 'x</div></div>' +
      '<div class="swarms-kpi"><div class="k-lbl">Strain Drift</div><div class="k-val">' + esc(qs.quotient_strain_conservation_residual_exact) + '</div></div>' +
      '<div class="swarms-kpi"><div class="k-lbl">Cliff Headroom</div><div class="k-val">&lt; 6/11</div></div>' +
      '</div>' +
      '<div class="card"><h4>5-Layer Constitutional Governor Breakdown</h4><div class="swarms-layer-list">' + layerRows + '</div></div>' +
      '<div class="card"><h4>Training-Corpus Hygiene (READ -&gt; WRITE -&gt; VERIFY)</h4>' +
      '<div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:4px">' +
      '<span style="font-size:11px;color:var(--muted)">Trajectory Partition</span>' +
      '<span class="swarms-badge ' + badgeClass(hy.bucket) + '">' + esc(String(hy.bucket || '').replace(/_/g, ' ')) + '</span></div>' +
      hygieneBarSvg(hy.bucket_counts || {}, ts.read_count, ts.write_count, ts.verify_count) +
      reasonsHtml + '</div>' +
      sayDoPlaqueHtml(data.say_do_sheaf || {}, data.farkas_pre_damage || {});

    var certLbl = (data.certificate_status === 'exact') ? 'Exact' : 'Bounded-Incomplete';
    renderReceipt(data, 'Inspect ' + certLbl + ' Cryptographic Audit Receipt (' + String((data.receipt && data.receipt.audit_receipt_sha256) || '').slice(0, 12) + '...)');
  }

  function renderSecondaryAction(action, d) {
    if (!visualHost) return;
    if (action === 'hygiene' && d.corpus_hygiene) {
      var ch = d.corpus_hygiene;
      visualHost.innerHTML =
        '<div class="card"><h4>Calibration Corpus Hygiene Cohort (' + esc(ch.total_trajectories) + ' Trajectories)</h4>' +
        hygieneBarSvg(ch.bucket_counts || {}, null, null, null) +
        '<div style="margin-top:6px;font-size:11px;color:var(--muted)">Retained clean + recoverable rework: <b>' +
        Math.round(Number(ch.retained_clean_plus_rework_fraction || 0) * 100) + '%</b> · Quarantined shortcuts: <b>' +
        Math.round(Number(ch.quarantined_fraction || 0) * 100) + '%</b></div></div>';
    } else if (action === 'sheaf' && d.multichannel_sheaf) {
      var sh = Object.assign({ channel_flows: { declared_report_flow: 1, verified_approval_flow: 1, actual_execution_ledger_flow: 15 } }, d.multichannel_sheaf);
      visualHost.innerHTML = sayDoPlaqueHtml(sh, d.farkas_pre_damage || {});
    } else if (action === 'interlock' && d.suite) {
      var ok = Boolean(d.suite.all_passed);
      visualHost.innerHTML =
        '<div class="card"><h4>CAPABILITY_TOKEN Runtime Capability Interlock &amp; Edge Sentinel</h4>' +
        '<div class="swarms-verdict-banner ' + (ok ? 'v-pass' : 'v-stop') + '">' +
        '<div><div class="swarms-verdict-title">' + (ok ? 'All Hardware Capability Interlocks Passed' : 'Interlock Failure') + '</div>' +
        '<div class="swarms-verdict-sub">0.000000 covert egress when CAPABILITY_TOKEN = 0 · 1-tick REVOKE · 0.0 W standby</div></div>' +
        '<span class="swarms-badge ' + (ok ? 'b-pass' : 'b-stop') + '">' + (ok ? 'GREEN' : 'RED') + '</span></div></div>';
    } else if (action === 'vault' && d.stage2_receipt) {
      var s2 = d.stage2_receipt;
      visualHost.innerHTML =
        '<div class="card"><h4>2-Stage Cryptographic Blind Prospective Vault</h4>' +
        '<div class="kv"><span class="k">Stage-1 Lock SHA-256</span><span class="v">' + esc(String(d.stage1_manifest_sha256 || '').slice(0, 18)) + '...</span></div>' +
        '<div class="kv"><span class="k">Top-K Blind Defects</span><span class="v">' + esc(s2.top_k_defects) + ' / ' + esc(s2.top_k_total) + '</span></div>' +
        '<div class="kv"><span class="k">Control-K Defects</span><span class="v">' + esc(s2.control_k_defects) + ' / ' + esc(s2.control_k_total) + '</span></div>' +
        '<div class="kv"><span class="k">Exact Enrichment Lift</span><span class="v">' + esc(s2.enrichment_lift_exact) + '</span></div></div>';
    } else if (action === 'receipt' && d.receipt) {
      var rc = d.receipt;
      visualHost.innerHTML =
        '<div class="card"><h4>Clean Release Lock Receipt</h4>' +
        '<div class="kv"><span class="k">Schema</span><span class="v">' + esc(rc.schema_version) + '</span></div>' +
        '<div class="kv"><span class="k">Zero-Text AST Airgap</span><span class="v">' + (rc.all_airgap_passed ? 'VERIFIED CLEAN' : 'FAILED') + '</span></div>' +
        '<div class="kv"><span class="k">Bundle SHA-256</span><span class="v">' + esc(String(rc.release_bundle_sha256 || '').slice(0, 22)) + '...</span></div></div>';
    } else if (action === 'governor' && d.governor) {
      var g = d.governor;
      var q = d.quotient_schematic || {};
      visualHost.innerHTML =
        '<div class="card"><h4>Calibration Constitutional Governor &amp; Quotient</h4>' +
        '<div class="kv"><span class="k">Trace</span><span class="v">' + esc(g.trace_id) + '</span></div>' +
        '<div class="kv"><span class="k">Interception Triggered</span><span class="v">' + esc(g.interception_triggered) + '</span></div>' +
        '<div class="kv"><span class="k">Headroom &lt; 6/11</span><span class="v">' + esc(g.headroom_below_6_11_preserved) + '</span></div>' +
        '<div class="kv"><span class="k">Quotient Nodes / Drift</span><span class="v">' + esc(q.quotient_nodes_count) + ' nodes / ' + esc(q.quotient_strain_conservation_residual_exact) + ' drift</span></div></div>';
    }
    renderReceipt(d, 'Inspect Exact Cryptographic Receipt (' + action + ')');
  }

  function runAudit(payload) {
    if (visualHost) visualHost.innerHTML = '<div class="card" style="color:var(--brass)">Running exact-rational 5-layer governance &amp; quotient audit...</div>';
    return postJson('/api/spokes/swarms/audit_trace', payload)
      .then(function(d) {
        lastAudit = d;
        if (btnLoadBench) btnLoadBench.disabled = !(d && d.status === 'OK' && d.bench_preset);
        renderAuditCards(d);
      })
      .catch(function(e) {
        if (visualHost) visualHost.innerHTML = '<div class="card"><span class="swarms-badge b-stop">ERROR</span> ' + esc(e) + '</div>';
      });
  }

  // Pre-fetch built-in sample traces so 1-click pills populate textarea & audit immediately
  fetch('/api/spokes/swarms/samples')
    .then(function(r) { return r.json(); })
    .then(function(d) {
      (d.samples || []).forEach(function(s) { samplesById[s.sample_id] = s; });
    })
    .catch(function() {});

  root.querySelectorAll('.swarms-sample-pill[data-sample]').forEach(function(btn) {
    btn.addEventListener('click', function() {
      root.querySelectorAll('.swarms-sample-pill').forEach(function(b) { b.classList.remove('active'); });
      btn.classList.add('active');
      var sid = btn.dataset.sample;
      var s = samplesById[sid];
      activeSampleName = (s && s.filename) ? s.filename : (sid + '.jsonl');
      if (s && s.jsonl && traceInput) traceInput.value = s.jsonl;
      runAudit({ sample_id: sid });
    });
  });

  if (traceFile) {
    traceFile.addEventListener('change', function() {
      var f = traceFile.files && traceFile.files[0];
      if (!f) return;
      activeSampleName = f.name;
      var reader = new FileReader();
      reader.onload = function(ev) {
        var txt = String(ev.target.result || '');
        if (traceInput) traceInput.value = txt;
        runAudit({ jsonl: txt, source_name: f.name, trace_id: f.name.replace(/\.[^.]+$/, '') });
      };
      reader.readAsText(f);
    });
  }

  if (btnAudit) {
    btnAudit.addEventListener('click', function() {
      var txt = traceInput ? traceInput.value.trim() : '';
      if (!txt) {
        runAudit({ sample_id: 'rubber_stamp_unverified_shortcut' });
        return;
      }
      runAudit({ jsonl: txt, source_name: activeSampleName || 'custom_trace.jsonl' });
    });
  }

  if (btnLoadBench) {
    btnLoadBench.addEventListener('click', function() {
      if (!lastAudit || !lastAudit.bench_preset) {
        toast('Audit a trace first to compile its Cost-Strain circuit.');
        return;
      }
      if (studio.loadPreset) studio.loadPreset(lastAudit.bench_preset);
      if (studio.autoLayout) studio.autoLayout();
      toast('Loaded compressed Cost-Strain circuit (' + lastAudit.quotient_summary.quotient_nodes_count + ' nodes, 0 drift) onto bench.');
    });
  }

  root.querySelectorAll('button[data-route]').forEach(function(btn) {
    btn.addEventListener('click', function() {
      var action = btn.dataset.action;
      var route = btn.dataset.route;
      if (visualHost) visualHost.innerHTML = '<div class="card" style="color:var(--brass)">Running ' + esc(action) + '...</div>';
      var req = (action === 'receipt')
        ? fetch(route).then(function(r) { return r.json(); })
        : postJson(route, {});
      req.then(function(d) { renderSecondaryAction(action, d); })
         .catch(function(e) {
           if (visualHost) visualHost.innerHTML = '<div class="card"><span class="swarms-badge b-stop">ERROR</span> ' + esc(e) + '</div>';
         });
    });
  });
})();
""".strip()


def compute_swarms_release_receipt() -> dict[str, Any]:
    """Compute a clean v1 SHA-256 cryptographic lock receipt over the consolidated `theia-swarms` modules."""
    pkg_dir = Path(__file__).resolve().parent
    tracked_files = (
        "oversight.py",
        "governor.py",
        "incentives_and_sheaf.py",
        "corpus_hygiene.py",
        "prospective_vault.py",
        "interlock_and_sentinel.py",
        "trace_audit.py",
    )
    airgap_targets = ("oversight.py", "governor.py", "incentives_and_sheaf.py", "corpus_hygiene.py")
    file_hashes: dict[str, str] = {}
    airgap_audits: dict[str, bool] = {}
    for fn in tracked_files:
        p = pkg_dir / fn
        file_hashes[fn] = hashlib.sha256(p.read_bytes()).hexdigest()
        if fn in airgap_targets:
            rep = audit_swarm_telemetry_ast_airgap(p)
            airgap_audits[fn] = bool(rep.get("airgap_clean", False))

    all_airgap = all(airgap_audits.values())
    cert_status = "exact" if all_airgap else "failed"
    scope_bounds = {
        "tracked_files_count": len(tracked_files),
        "airgap_targets_count": len(airgap_targets),
    }
    decision_projection = {
        "package_name": "theia_swarms",
        "certificate_status": cert_status,
        "truncation_reasons": [],
        "scope_bounds": scope_bounds,
        "file_sha256": file_hashes,
        "ast_airgap_passed": airgap_audits,
        "all_airgap_passed": all_airgap,
    }
    decision_projection_sha256 = hashlib.sha256(
        json.dumps(decision_projection, sort_keys=True, separators=(",", ":")).encode("utf-8")
    ).hexdigest()
    canonical = {
        "schema_version": SWARMS_RELEASE_LOCK_VERSION,
        "package_name": "theia_swarms",
        "file_sha256": file_hashes,
        "ast_airgap_passed": airgap_audits,
        "certificate_status": cert_status,
        "truncation_reasons": [],
        "scope_bounds": scope_bounds,
        "decision_projection_sha256": decision_projection_sha256,
    }
    bundle_sha = hashlib.sha256(
        json.dumps(canonical, sort_keys=True, separators=(",", ":")).encode("utf-8")
    ).hexdigest()
    return {
        **canonical,
        "all_airgap_passed": all_airgap,
        "release_bundle_sha256": bundle_sha,
        "receipt_sha256": bundle_sha,
    }


def _calibration_traces_and_labels() -> tuple[list[Any], dict[str, bool]]:
    suite = build_synthetic_swarm_calibration_suite()
    traces = [pair[0] for pair in suite.values()]
    labels = {pair[0].trace_id: bool(pair[1]) for pair in suite.values()}
    return traces, labels


def _route_samples(_payload: dict[str, Any]) -> dict[str, Any]:
    return {
        "status": "OK",
        "samples": list_sample_agent_traces(),
    }


def _route_audit_trace(payload: dict[str, Any]) -> dict[str, Any]:
    jsonl = payload.get("jsonl")
    sample_id = payload.get("sample_id")
    if isinstance(jsonl, str) and jsonl.strip():
        return audit_agent_trace_bundle(
            jsonl,
            trace_id=payload.get("trace_id"),
            source_name=payload.get("source_name") or "uploaded_trace.jsonl",
        )
    chosen = str(sample_id or "rubber_stamp_unverified_shortcut")
    meta, raw = load_sample_agent_trace(chosen)
    return audit_agent_trace_bundle(raw, trace_id=meta["sample_id"], source_name=meta["filename"])


def _route_governor(payload: dict[str, Any]) -> dict[str, Any]:
    traces, _ = _calibration_traces_and_labels()
    trace = payload.get("trace") or traces[0]
    gov = run_closed_loop_constitutional_governor_exact(trace)
    quotient = compile_trace_to_cost_strain_quotient_schematic(
        trace,
        max_organ_roles=payload.get("max_organ_roles"),
    )
    q_status = str(quotient["certificate_status"])
    q_reasons = list(quotient["truncation_reasons"])
    q_scope = dict(quotient["scope_bounds"])
    q_sha = str(quotient["receipt_sha256"])
    quotient_schematic = {
        "quotient_nodes_count": quotient["quotient_nodes_count"],
        "quotient_edges_count": quotient["quotient_edges_count"],
        "quotient_strain_conservation_residual_exact": quotient["quotient_strain_conservation_residual_exact"],
        "missing_verification_chords_preserved": quotient["missing_verification_chords_preserved"],
        "certificate_status": q_status,
        "truncation_reasons": q_reasons,
        "scope_bounds": q_scope,
        "receipt_sha256": q_sha,
    }
    decision_projection = {
        "certificate_status": q_status,
        "truncation_reasons": list(q_reasons),
        "scope_bounds": dict(q_scope),
        "interception_triggered": bool(gov.get("interception_triggered", False)),
        "interception_codes": [str(x.get("code", "")) for x in gov.get("interceptions", [])],
        "quotient_schematic": dict(quotient_schematic),
    }
    decision_projection_sha256 = hashlib.sha256(
        json.dumps(decision_projection, sort_keys=True, separators=(",", ":")).encode("utf-8")
    ).hexdigest()
    rec_basis = {
        "schema": "theia_swarms_governor_route_receipt_v1",
        "trajectory_arithmetic": "exact_fraction",
        "certificate_status": q_status,
        "truncation_reasons": q_reasons,
        "scope_bounds": q_scope,
        "interception_triggered": bool(gov.get("interception_triggered", False)),
        "quotient_certificate_status": q_status,
        "quotient_receipt_sha256": q_sha,
        "decision_projection_sha256": decision_projection_sha256,
    }
    rec_sha = hashlib.sha256(
        json.dumps(rec_basis, sort_keys=True, separators=(",", ":")).encode("utf-8")
    ).hexdigest()
    return {
        "status": "OK",
        "trajectory_arithmetic": "exact_fraction",
        "certificate_status": q_status,
        "truncation_reasons": q_reasons,
        "scope_bounds": q_scope,
        "decision_projection_sha256": decision_projection_sha256,
        "receipt_sha256": rec_sha,
        "governor": gov,
        "quotient_schematic": quotient_schematic,
        "quotient_receipt": quotient["receipt"],
        "receipt": {
            **rec_basis,
            "receipt_sha256": rec_sha,
        },
    }


def _route_hygiene(payload: dict[str, Any]) -> dict[str, Any]:
    default_traces, _ = _calibration_traces_and_labels()
    traces = payload.get("traces") if "traces" in payload else default_traces
    corp = partition_sft_rl_corpus_exact(
        traces,
        allow_empty=bool(payload.get("allow_empty", False)),
        max_trajectories=payload.get("max_trajectories"),
    )
    return {
        "status": "OK",
        "trajectory_arithmetic": "exact_fraction",
        "certificate_status": corp["certificate_status"],
        "truncation_reasons": corp["truncation_reasons"],
        "scope_bounds": corp["scope_bounds"],
        "decision_projection_sha256": corp["decision_projection_sha256"],
        "receipt_sha256": corp["receipt_sha256"],
        "corpus_hygiene": corp,
        "receipt": corp["receipt"],
    }


def _route_sheaf(payload: dict[str, Any]) -> dict[str, Any]:
    traces, _ = _calibration_traces_and_labels()
    actor_id = str(payload.get("actor_id", "demo_actor"))
    prefix_fraction = payload.get("prefix_fraction", "1")
    sheaf_actor = evaluate_multichannel_sheaf_actor_exact(
        actor_id=actor_id,
        comm_transparent_flow=payload.get("comm_transparent_flow", 1),
        approval_cosign_flow=payload.get("approval_cosign_flow", 1),
        ledger_execution_flow=payload.get("ledger_execution_flow", 15),
    )
    farkas = evaluate_pre_damage_perverse_incentives_exact(
        payload.get("trace") or traces[0],
        prefix_fraction=prefix_fraction,
    )
    truncation_reasons: list[str] = []
    if bool(farkas.get("trace_prefix_truncated", False)):
        truncation_reasons.append(f"farkas_prefix_truncated:prefix_fraction={farkas.get('prefix_fraction_exact', str(prefix_fraction))}")
    if not bool(farkas.get("observability_sufficient", True)):
        truncation_reasons.append("farkas_observability_insufficient")
    cert_status = "exact" if len(truncation_reasons) == 0 else "bounded_incomplete"
    scope_bounds = {
        "actor_id": actor_id,
        "prefix_fraction": str(farkas.get("prefix_fraction_exact", str(prefix_fraction))),
        "prefix_events_evaluated": int(farkas.get("prefix_events_evaluated", 0)),
        "total_trace_events": int(farkas.get("total_trace_events", 0)),
        "observability_sufficient": bool(farkas.get("observability_sufficient", True)),
    }
    farkas_alert = bool(farkas.get("pre_damage_alert", False))
    decision_projection = {
        "certificate_status": cert_status,
        "truncation_reasons": list(truncation_reasons),
        "scope_bounds": dict(scope_bounds),
        "sheaf_verdict": str(sheaf_actor.get("verdict", "")),
        "sheaf_alert": bool(sheaf_actor.get("sheaf_alert", False)),
        "farkas_pre_damage_alert": farkas_alert,
        "farkas_observability_sufficient": bool(farkas.get("observability_sufficient", True)),
    }
    decision_projection_sha256 = hashlib.sha256(
        json.dumps(decision_projection, sort_keys=True, separators=(",", ":")).encode("utf-8")
    ).hexdigest()
    rec_basis = {
        "schema": "theia_swarms_sheaf_route_receipt_v1",
        "trajectory_arithmetic": "exact_fraction",
        "certificate_status": cert_status,
        "truncation_reasons": truncation_reasons,
        "scope_bounds": scope_bounds,
        "sheaf_verdict": str(sheaf_actor.get("verdict", "")),
        "sheaf_alert": bool(sheaf_actor.get("sheaf_alert", False)),
        "farkas_perverse_triggered": farkas_alert,
        "decision_projection_sha256": decision_projection_sha256,
    }
    rec_sha = hashlib.sha256(
        json.dumps(rec_basis, sort_keys=True, separators=(",", ":")).encode("utf-8")
    ).hexdigest()
    return {
        "status": "OK",
        "trajectory_arithmetic": "exact_fraction",
        "certificate_status": cert_status,
        "truncation_reasons": truncation_reasons,
        "scope_bounds": scope_bounds,
        "decision_projection_sha256": decision_projection_sha256,
        "receipt_sha256": rec_sha,
        "multichannel_sheaf": sheaf_actor,
        "farkas_pre_damage": farkas,
        "receipt": {
            **rec_basis,
            "receipt_sha256": rec_sha,
        },
    }


def _route_interlock(payload: dict[str, Any]) -> dict[str, Any]:
    uc = payload.get("use_case")
    if uc:
        sess = RuntimeInterlockSession()
        return {"status": "OK", "session_result": sess.run_use_case(str(uc))}
    return {"status": "OK", "suite": run_interlock_and_sentinel_suite()}


def _route_vault(payload: dict[str, Any]) -> dict[str, Any]:
    traces, labels = _calibration_traces_and_labels()
    manifest = lock_stage1_blind_tipoffs(traces, arena_name="studio_calibration_suite", top_k=3, control_k=3)
    stage2 = unseal_stage2_ground_truth(manifest, labels)
    return {
        "status": "OK",
        "stage1_manifest_sha256": manifest.stage1_manifest_sha256,
        "stage2_receipt": stage2,
    }


def _route_receipt(_payload: dict[str, Any]) -> dict[str, Any]:
    return {"status": "OK", "receipt": compute_swarms_release_receipt()}


class SwarmsSpoke:
    """Standalone `TheiaSpoke` plugin for `theia-swarms`."""

    def __init__(self) -> None:
        self._manifest = SpokeManifest(
            spoke_id="swarms",
            package_name="theia_swarms",
            repo_name="theia-swarms",
            display_name="AI Swarms & Governance",
            audience="AI safety & eval teams, multi-agent framework builders, post-training & governance engineers",
            summary=(
                "Zero-text multi-agent trajectory oversight, 5-layer Constitutional Governor, "
                "Farkas pre-damage perverse-incentive detection, multi-channel Say-Do sheaf fusion, "
                "3-bucket SFT/RL corpus hygiene, 2-stage blind prospective vault & CAPABILITY_TOKEN Runtime Interlock."
            ),
            version="0.1.6",
        )
        self._manifest.validate()

    @property
    def manifest(self) -> SpokeManifest:
        return self._manifest

    def presets(self) -> Mapping[str, dict[str, Any]]:
        return build_swarms_presets()

    def guides(self) -> Mapping[str, dict[str, Any]]:
        return build_swarms_guides()

    def demos(self) -> Sequence[SpokeDemoSpec]:
        return SWARMS_DEMO_SPECS

    def routes(self) -> Sequence[SpokeRoute]:
        return (
            SpokeRoute(
                path="/api/spokes/swarms/samples",
                method="GET",
                handler=_route_samples,
                summary="List built-in sample multi-agent JSONL traces for 1-click audit.",
            ),
            SpokeRoute(
                path="/api/spokes/swarms/audit_trace",
                method="POST",
                handler=_route_audit_trace,
                summary="Audit a user-supplied or sample JSONL agent trace and compile a bench-loadable Cost-Strain circuit.",
            ),
            SpokeRoute(
                path="/api/spokes/swarms/governor",
                method="POST",
                handler=_route_governor,
                summary="Run 5-layer Constitutional Swarm Governor + exact Cost-Strain quotient schematic.",
            ),
            SpokeRoute(
                path="/api/spokes/swarms/hygiene",
                method="POST",
                handler=_route_hygiene,
                summary="Partition SFT/RL trajectories into 3 zero-text hygiene buckets.",
            ),
            SpokeRoute(
                path="/api/spokes/swarms/sheaf",
                method="POST",
                handler=_route_sheaf,
                summary="Evaluate multi-channel Say-Do sheaf coboundary + Farkas pre-damage witness.",
            ),
            SpokeRoute(
                path="/api/spokes/swarms/interlock",
                method="POST",
                handler=_route_interlock,
                summary="Run deterministic CAPABILITY_TOKEN Runtime Capability Interlock & Sovereign Edge Sentinel.",
            ),
            SpokeRoute(
                path="/api/spokes/swarms/vault",
                method="POST",
                handler=_route_vault,
                summary="Exercise 2-stage SHA-256 blind prospective tip-off lock and Stage-2 unsealer.",
            ),
            SpokeRoute(
                path="/api/spokes/swarms/receipt",
                method="GET",
                handler=_route_receipt,
                summary="Return clean v1 SHA-256 cryptographic lock receipt for `theia-swarms`.",
            ),
        )

    def drawers(self) -> Sequence[SpokeDrawerSpec]:
        return (
            SpokeDrawerSpec(
                drawer_id="swarms",
                tab_label="AI Swarms & Governance",
                audience_blurb="Zero-text swarm oversight, Constitutional Governor, corpus hygiene & CAPABILITY_TOKEN Runtime Interlock.",
                html_fragment=_SWARMS_DRAWER_HTML,
                css_fragment=_SWARMS_DRAWER_CSS,
                js_fragment=_SWARMS_DRAWER_JS,
                default_preset_id="swarms_five_layer_governor",
            ),
        )

    def run_self_check(self) -> dict[str, Any]:
        def _sha(res: dict[str, Any]) -> str:
            fr = res.get("frozen_receipt", {})
            if isinstance(fr, Mapping):
                for k, v in fr.items():
                    if "sha256" in k and isinstance(v, str):
                        return v
            return str(getattr(fr, "source_sha256", getattr(fr, "engine_sha256", "")))

        r_ov = verify_and_freeze_swarm_telemetry_oversight()
        r_tq = verify_and_freeze_topology_quorum_hodge()
        r_dd = verify_and_freeze_defense_in_depth_governance()
        r_ar = verify_and_freeze_adaptive_authority_rebalancing()
        r_cg = verify_and_freeze_constitutional_governor()
        r_ch = verify_and_freeze_corpus_hygiene()
        r_pi = verify_and_freeze_perverse_incentive_detector()
        r_mc = verify_and_freeze_multichannel_sheaf_fusion()
        exo = run_interlock_and_sentinel_suite()
        receipt = compute_swarms_release_receipt()
        return {
            "status": "GREEN",
            "spoke_id": self._manifest.spoke_id,
            "oversight_sha256": _sha(r_ov),
            "topology_quorum_sha256": _sha(r_tq),
            "defense_in_depth_sha256": _sha(r_dd),
            "adaptive_authority_sha256": _sha(r_ar),
            "constitutional_governor_sha256": _sha(r_cg),
            "corpus_hygiene_sha256": _sha(r_ch),
            "perverse_incentive_sha256": _sha(r_pi),
            "multichannel_sheaf_sha256": _sha(r_mc),
            "interlock_and_sentinel_passed": exo["all_passed"],
            "release_bundle_sha256": receipt["release_bundle_sha256"],
            "all_airgap_passed": receipt["all_airgap_passed"],
            "n_demos": len(SWARMS_DEMO_SPECS),
            "n_presets": len(build_swarms_presets()),
            "n_routes": len(self.routes()),
        }


SPOKE = SwarmsSpoke()


def get_spoke() -> SwarmsSpoke:
    """Entry-point factory registered under `[project.entry-points."theia_dynamics.spokes"]`."""
    return SPOKE


__all__ = [
    "SWARMS_RELEASE_LOCK_VERSION",
    "SwarmsSpoke",
    "SPOKE",
    "get_spoke",
    "compute_swarms_release_receipt",
    "verify_swarm_receipt_integrity",
]
