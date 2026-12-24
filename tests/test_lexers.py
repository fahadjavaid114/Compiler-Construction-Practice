"""Regression checks for the classroom Flex lexers, using only sample inputs."""
import pathlib
import re
import subprocess
import tempfile
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[1]

def run(name, *args, input_text=None):
    return subprocess.run(
        [str(ROOT / "build" / name), *map(str, args)],
        text=True, input=input_text, capture_output=True, cwd=ROOT,
    )

class LexersTest(unittest.TestCase):
    def test_token_table_and_line_numbers(self):
        result = run("q2", ROOT / "assignment-01/Q2/test.c")
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertRegex(result.stdout, r"Keyword\s+\|\s+int\s+\|\s+2")
        self.assertRegex(result.stdout, r"Float Constant\s+\|\s+2\.5\s+\|\s+11")
        self.assertNotIn("Calculate factorial", result.stdout)

    def test_token_capacity(self):
        with tempfile.TemporaryDirectory() as directory:
            p = pathlib.Path(directory) / "input.c"
            p.write_text("x " * 1001)
            result = run("q2", p)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("token capacity exceeded", result.stderr)

    def test_token_counts(self):
        result = run("q3", ROOT / "assignment-01/Q3/test.c")
        self.assertEqual(result.returncode, 0, result.stderr)
        counters = dict(re.findall(r"^([^:\n]+?)\s*:\s*(\d+)$", result.stdout, re.M))
        self.assertEqual(counters, {
            "Keywords": "10", "Identifiers": "12", "Numeric Constants": "5",
            "Special Symbols & Operators": "26",
        })

    def test_comment_removal_and_string_preservation(self):
        with tempfile.TemporaryDirectory() as directory:
            p = pathlib.Path(directory) / "input.c"
            p.write_text('int a; // note\n"// literal" /* comment */\n')
            result = run("q4", p)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(result.stdout, 'int a; \n"// literal" \n')

    def test_category_only_lexer(self):
        original = (ROOT / "assignment-03/sample.c").read_text()
        result = run("token-categories", input_text=original)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertEqual(result.stdout.splitlines(), [
            "KEYWORD", "IDENTIFIER", "ASSIGNMENT_OPERATOR", "INTEGER", "DELIMITER",
            "KEYWORD", "IDENTIFIER", "ASSIGNMENT_OPERATOR", "FLOATING_POINT", "DELIMITER",
            "KEYWORD", "DELIMITER", "IDENTIFIER", "RELATIONAL_OPERATOR", "INTEGER",
            "LOGICAL_OPERATOR", "IDENTIFIER", "RELATIONAL_OPERATOR", "FLOATING_POINT",
            "DELIMITER", "DELIMITER", "IDENTIFIER", "ASSIGNMENT_OPERATOR", "IDENTIFIER",
            "ARITHMETIC_OPERATOR", "INTEGER", "DELIMITER", "DELIMITER",
        ])

    def test_basic_lexer(self):
        original = (ROOT / "class-participation/sample.c").read_text()
        result = run("basic-lexer", input_text=original)
        self.assertEqual(result.returncode, 0, result.stderr)
        for label in ["Data Type = int", "Keyword = main", "NUMBER = 10", "Operator = +"]:
            self.assertIn(label, result.stdout)

if __name__ == "__main__":
    unittest.main()
