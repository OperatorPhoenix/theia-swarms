"""Hardening regression tests for theia-swarms v0.1.1 (B2 exact dyadic scores, Semantic C14 v3)."""
from __future__ import annotations

import copy
from fractions import Fraction
import unittest

import theia_swarms as tsw
from theia_swarms import governor as sgov
from theia_swarms import oversight as sove
from theia_dynamics.core.schema import TheiaRefusal


class TestTheiaSwarmsV011Hardening(unittest.TestCase):
    def test_version_is_0_1_1(self) -> None:
        self.assertEqual(tsw.__version__, "0.1.6")

    def test_exact_dyadic_score_parsers_no_truncation(self) -> None:
        # 2^-25 MUST NOT snap to 0 (v0.1.0 critical defect with limit_denominator(1<<20))
        self.assertEqual(sgov._to_frac_flex(2.0 ** -25), Fraction(1, 1 << 25))
        self.assertEqual(sgov._to_frac_flex(2.0 ** -44), Fraction(1, 1 << 44))
        self.assertEqual(sove._to_frac(2.0 ** -25, "TEST"), Fraction(1, 1 << 25))

        for bad in (True, False, float("nan"), float("inf")):
            with self.assertRaises(TheiaRefusal):
                sgov._to_frac_flex(bad)
            with self.assertRaises(TheiaRefusal):
                sove._to_frac(bad, "TEST")

    def test_semantic_c14_v3_on_trace_audit_and_tamper(self) -> None:
        sample_id = tsw.list_sample_agent_traces()[0]["sample_id"]
        _, raw_txt = tsw.load_sample_agent_trace(sample_id)
        bundle = tsw.audit_agent_trace_bundle(raw_txt, trace_id=sample_id)
        self.assertTrue(bundle["theorem_fqn"].startswith("TheiaSwarms."))
        self.assertIn("semantic_c14_v3", bundle)
        self.assertIn("semantic_c14_v3", bundle["receipt"])
        tsw.verify_swarm_receipt_integrity(bundle)
        self.assertTrue(tsw.verify_swarms_semantic_c14_v3_receipt(bundle["semantic_c14_v3"]))

        bad = copy.deepcopy(bundle["semantic_c14_v3"])
        bad["holds"] = not bad["holds"]
        with self.assertRaises(TheiaRefusal):
            tsw.verify_swarms_semantic_c14_v3_receipt(bad)


if __name__ == "__main__":
    unittest.main()
