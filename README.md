# Compiler Construction Practice

A collection of practical exercises from the Compiler Construction course (BCS, semester 7), focused on the lexical-analysis stage of a compiler. These are standalone educational Flex/Lex scanners written with C actions, rather than a complete compiler or parser.

## Exercises

| Directory | Purpose |
| --- | --- |
| `assignment-01/Q2/` | Recognize selected C-like token types, retain lexemes and source line numbers, skip comments, and report invalid characters. |
| `assignment-01/Q3/` | Count keywords, identifiers, numeric constants and individual special symbols/operators. |
| `assignment-01/Q4/` | Strip single-line and block comments while preserving matched string literals and other source text. |
| `assignment-01/Q5/` | Original C-like sample input for a separate exercise; no corresponding scanner or parser source was recovered. This is not intended to compile as standard C. |
| `assignment-03/` | A recovered token-category-only scanner handling selected keywords, number forms, relational/logical/arithmetic operators and delimiters. |
| `class-participation/` | Introductory scanner demonstrating keyword, identifier, numeric literal, operator, and separator rules. |

The sample C files are lexer inputs, not standalone applications. Questions, exam sheets, generated code and original binaries are intentionally omitted.

## Local run setup

Clone the repository (or download its ZIP and open the extracted folder):

```sh
git clone https://github.com/fahadjavaid114/Compiler-Construction-Practice.git
cd Compiler-Construction-Practice
```


Requirements: GNU Flex (2.6.4 tested), a C compiler such as GCC, GNU Make, and Python 3 for the regression tests. On Debian/Ubuntu, for example:

```bash
sudo apt install flex build-essential python3
make
make test
```

Run the original input fixtures:

```bash
./build/q2 assignment-01/Q2/test.c
./build/q3 assignment-01/Q3/test.c
./build/q4 assignment-01/Q4/test.c
./build/token-categories < assignment-03/sample.c
./build/basic-lexer < class-participation/sample.c
```

For example, the token counter reports 10 keywords, 12 identifiers, 5 numeric constants and 26 special symbols/operators for its original sample.

## Scope and verification

All five scanners build from their Flex source and execute against the included sample inputs. The automated tests check token classification, line tracking and bounded token storage, token counts, comment stripping, token-category output and the introductory scanner. The original introductory scanner echoes unmatched characters (Flex's default rule); the category-only scanner recognizes only its specified categories. These are intentionally limited practice lexers, not standards-compliant C compilers, and do not perform semantic analysis or code generation.

The original token table has a fixed capacity of 1,000 entries; the public build adds a bounds check so an oversized input fails safely. The other recovered lexer logic is unchanged. Assignment 3 and class-participation source were transcribed from the submitted Word documents; Assignment 1 source and fixtures were recovered from the submitted source archive.

## Credits

- Fahad Javaid – original coursework and repository owner.
- M. Saad – joint Assignment 1 and Assignment 3 work.
- Muhammad Sohaib – joint class-participation work.

The build configuration, tests and documented bounds check were added during repository preparation.
