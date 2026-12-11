# wEKIN-do-it


# Team Members

- Kyler Zook
- Bronson Juette
- Chase Nave
- Keehin McCann
- Ben Siddens


## DEMO

https://github.com/Broncena/wEKIN-do-it

https://youtu.be/3i1MqA2brQM

## Project Overview

This project implements a lightweight Python parser using **ANTLR 4**.

The purpose of the project is to define a grammar capable of recognizing and parsing a simplified subset of Python syntax. The grammar supports variable assignments, arithmetic expressions, common data types, lists, assignment operators, and if/elif/else blocks with conditional expressions.

The parser is designed to recognize the syntax demonstrated in the provided Deliverable 1 and Deliverable 2 sample programs while supporting generalized expressions and values.

This implementation is not intended to support the entire Python programming language.

## 1. Project Files

**`parser_project.g4`**

The primary ANTLR grammar file containing the lexer and parser rules for the supported Python syntax.

**`online-tester.g4`**

An experimental grammar originally used for testing individual token recognition. This file is not required for generating the main parser and is not part of the final submission.

**`README.md`**

Project documentation, including supported functionality, dependencies, setup instructions, and testing procedures.

**`project_deliverable_1.py`**

Sample Python program provided by the instructor for testing arithmetic and assignment expressions.

**`project_deliverable_2.py`**

Sample Python program provided by the instructor for testing conditional expressions and if/elif/else blocks.

**`project_deliverable_3.py`**

Sample Python pogram provided by the instructor for testing while and for loops, nested structures, and support for comments.

**`run_parser.py`**

Reads a source file, runs the generated lexer and parser, and prints the parse tree or reports errors.

## 2. Supported Language Features

The grammar currently supports the following Python features.

### Variables and Identifiers

Variables can contain letters, digits, and underscores. Identifiers cannot begin with a digit.

Examples:

- `x = 10`
- `variable_name = 25`
- `x1 = 100`

### Data Types and Literals

Supported literals include:

- Integers: `123`, `0`, `-1000`
- Floating-point numbers: `1.23`, `4.5`, `.75`
- Strings: `"Hello"`, `'Python'`
- Booleans: `True`, `False`
- Lists: `[1, 2, 3]`, `['a', 'b', 'c']`

Negative values are recognized through unary arithmetic operators.

### Arithmetic Operations

The parser supports the following arithmetic operators:

| Operator | Description |
|---|---|
| `+` | Addition |
| `-` | Subtraction |
| `*` | Multiplication |
| `/` | Division |
| `%` | Modulus |

Example expressions:

- `x = 10 + 5`
- `y = x / 2`
- `z = (10 + 5) * 2`
- `result = -1000`

Arithmetic precedence is handled through separate grammar rules for additive, multiplicative, and unary expressions.

### Assignment Operations

The grammar recognizes the following assignment operators:

| Operator | Description |
|---|---|
| `=` | Assignment |
| `+=` | Addition assignment |
| `-=` | Subtraction assignment |
| `*=` | Multiplication assignment |
| `/=` | Division assignment |

Example statements:

- `x = 10`
- `x += 5`
- `x -= 2`
- `x *= 3`
- `x /= 2`

### Lists

Lists can contain integers, floats, strings, Boolean values, variables, and expressions.

Examples:

- `numbers = [1, 2, 3, 4, 5]`
- `letters = ['a', 'b', 'c']`
- `values = [1.5, 2.5, 3.5]`
- `mixed = [1, "hello", True]`

### Conditional Expressions and Blocks

The parser supports:

- `if`, `elif`, and `else` blocks
- Comparison operators: `<`, `<=`, `>`, `>=`, `==`, `!=`
- Boolean operators: `and`, `or`, `not`
- Boolean variables and parenthesized conditions
- Indentation using spaces or tabs

Comparisons have higher precedence than `not`, followed by `and`, then `or`.

Example:

```python
if x > 10:
    result = 1
elif (not flag) and x <= 10:
    result = 2
else:
    result = 0
```

Indentation is represented by `INDENT` and `DEDENT` tokens to identify block boundaries.

### Loops and Nested Structures

The parser supports:
- while loops and for loops over
    - lists
    - variables
    - range() 
- supports one, two, or three arguments
- Conditional blocks and loops can be nested
- Grammar also recognizes break and continue statements.

```python
for i in range(0, 10, 2):
    if i > 4:
        value = i
    else:
        value = 0

while value > 0:
    value -= 1
```


### Comments

Parser ignores # comments on seperate lines, after statements, and after block headers.Comments can also appear at the end of a file without a trailing newline. It additionally skips triple-single-quoted blocks used as comments in the supplied sample.


# Full-line comment
```python
value = i  # Inline comment

while value > 0:  # Block-header comment
    value -= 1
```

## 3. Dependencies

This project uses **ANTLR 4.13.2**, with Python as the parser execution target. Java is used to run the ANTLR generator.

Required dependencies:

1. Python 3
2. Java Development Kit (JDK 11 or newer)
3. ANTLR 4.13.2 complete JAR
4. Python package `antlr4-python3-runtime==4.13.2`

The ANTLR JAR can be downloaded from:

https://www.antlr.org/download.html

Download `antlr-4.13.2-complete.jar`.

## 4. Environment Setup

### Step 1: Verify Java and Python

Verify installation by opening a terminal and running:

```bash
java -version
python3 --version
```

Both commands should display installed version information.

On Windows, use `python` instead of `python3` if that is your Python command.

### Step 2: Download ANTLR

Download `antlr-4.13.2-complete.jar` from the official ANTLR website.

For the commands below, place the JAR file in the same directory as `parser_project.g4`.

### Step 3: Install the Python Runtime

```bash
python3 -m pip install antlr4-python3-runtime==4.13.2
```

### Step 4: Generate the Parser

Open a terminal in the project directory and execute:

```bash
java -jar antlr-4.13.2-complete.jar -Dlanguage=Python3 parser_project.g4
```

ANTLR generates Python lexer and parser files based on the grammar.

Generated files include:

- `parser_projectLexer.py`
- `parser_projectParser.py`
- `parser_projectListener.py`

Additional token and metadata files are also generated.

Run this command again whenever `parser_project.g4` changes. Do not edit the generated files directly.

## 5. Running the Parser

Run either instructor-provided sample from the project directory:

```bash
python3 run_parser.py project_deliverable_1.py
python3 run_parser.py project_deliverable_2.py
python3 run_parser.py project_deliverable_3.py
```

The runner uses `program` as the grammar's starting rule and prints the resulting parse tree in textual form.

The input file is parsed, not executed. Successful parsing returns exit status `0`. Lexer, parser, indentation, or file-reading errors are reported with exit status `1`.

## 6. Test Cases

The grammar is designed to handle the instructor-provided sample programs and additional variations of supported syntax.

Examples of positive test cases include:

| Input | Feature Tested |
|---|---|
| `x = 5` | Integer assignment |
| `x = -1000` | Negative integer |
| `x = 1.23` | Floating-point assignment |
| `x = "hello"` | String assignment |
| `x = True` | Boolean assignment |
| `x = y` | Variable reference |
| `x = 5 + 3 * 2` | Arithmetic precedence |
| `x = (5 + 3) * 2` | Parentheses |
| `x += 10` | Addition assignment |
| `x *= 3` | Multiplication assignment |
| `x = [1, 2, 3]` | List literal |
| `x = []` | Empty list |
| `x = ['a', 'b', 'c']` | String list |
| `while x > 0:` with an indented body | While loop |
| `for x in [1, 2, 3]:` with an indented body | For loop over a list |
| `for i in range(5):` with an indented body | Range with one argument |
| `for i in range(0, 5):` with an indented body | Range with two arguments |
| `for i in range(0, 10, 2):` with an indented body | Range with three arguments |
| An `if` block inside a loop | Nested structures |
| `break` inside a loop | Break statement |
| `continue` inside a loop | Continue statement |
| `# comment` | Full-line comment |
| `x = 5 # comment` | Inline comment |
| `if True: # comment` with an indented body | Comment after a block header |
| A final `# comment` without a trailing newline | Comment at end of file |
| `'''comment text'''` | Triple-single-quoted block |

Examples of invalid syntax that should be rejected include:

| Input | Reason |
|---|---|
| `123x = 5` | Invalid identifier |
| `x =` | Missing expression |
| `x = [1, 2` | Missing closing bracket |
| `x = 5 +` | Incomplete arithmetic expression |
| A loop header without `:` | Missing colon |
| An unindented statement after `if`, `while`, or `for` | Missing required indentation |
| A dedent that does not match an enclosing indentation level | Inconsistent indentation |

All three supplied deliverable files parsed successfully during testing.

The GitHub repository retains the README and supporting development files for documentation and continued project development.
