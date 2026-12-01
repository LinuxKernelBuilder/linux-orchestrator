import json
from pathlib import Path
import re
import unittest

class PlatformContract(unittest.TestCase):
    def test_catalog(self):
        rows = json.loads(Path("catalog.json").read_text())
        self.assertEqual(len(rows), 22)
        self.assertEqual(len({row["repo"] for row in rows}), 22)
        for row in rows:
            self.assertRegex(row["repo"], r"^(LinuxKernelBuilder|XXTX-TOP)/[A-Za-z0-9_.-]+$")
            self.assertTrue(row["summary"])

    def test_pins(self):
        workflow = Path(".github/workflows/platform.yml").read_text()
        for action in re.findall(r"uses: (\S+)", workflow):
            self.assertRegex(action, r"@[0-9a-f]{40}$")

if __name__ == "__main__":
    unittest.main()
