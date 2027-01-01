"""Unittest wrapper executing `test_theia_swarms.run_all_tests()` under `python -I -P -B -O -m unittest`."""
from __future__ import annotations

import importlib.util
from pathlib import Path
import unittest


class TestTheiaSwarmsSuite(unittest.TestCase):
    def test_full_theia_swarms_suite(self) -> None:
        target = Path(__file__).resolve().with_name("test_theia_swarms.py")
        spec = importlib.util.spec_from_file_location("_theia_swarms_suite", target)
        self.assertIsNotNone(spec)
        self.assertIsNotNone(spec.loader)
        mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(mod)
        res = mod.run_checks()
        self.assertEqual(res.get("verdict"), "GREEN")


if __name__ == "__main__":
    unittest.main()
