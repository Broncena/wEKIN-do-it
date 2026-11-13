# wEKIN-do-it

## Project Overview

This project implements a lightweight Python parser using **ANTLR 4**.

The purpose of the project is to define a grammar capable of recognizing and parsing a simplified subset of Python syntax. The grammar supports variable assignments, arithmetic expressions, common data types, lists, and assignment operators.

The parser is designed to recognize the syntax demonstrated in the provided Milestone 1 sample program while supporting generalized expressions and values.

This implementation is not intended to support the entire Python programming language.

## 1. Project Files

**`parser_project.g4`**

The primary ANTLR grammar file containing the lexer and parser rules for the supported Python syntax.

**`online-tester.g4`**

An experimental grammar originally used for testing individual token recognition. This file is not required for generating the main parser and is not part of the final submission.

**`README.md`**

Project documentation, including supported functionality, dependencies, setup instructions, and testing procedures.

**`project_deliverable_1.py`**

Sample Python program provided by the instructor for testing the grammar.

## 2. Supported Language Features

The grammar currently supports the following Python features.

### Variables and Identifiers

Variables can contain letters, digits, and underscores. Identifiers cannot begin with a digit.

Examples:

- `x = 10`
- `variable_name = 25`
- `value2 = 100`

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

## 3. Dependencies

This project uses **ANTLR 4.13.2**, with Java as the parser generation and execution target.

Required dependencies:

1. Java Development Kit (JDK 11 or newer)
2. ANTLR 4.13.2 complete JAR

The ANTLR JAR can be downloaded from:

https://www.antlr.org/download.html

Download `antlr-4.13.2-complete.jar`.

No Python installation or third-party Python packages are required to generate and test the Java-based parser. Python is the language being parsed, not the implementation language of the generated parser.

## 4. Environment Setup

### Step 1: Install Java

Install a compatible JDK if Java is not already installed.

Verify installation by opening a terminal and running:

`java -version`

`javac -version`

Both commands should display installed Java version information.

### Step 2: Download ANTLR

Download `antlr-4.13.2-complete.jar` from the official ANTLR website.

For the commands below, place the JAR file in the same directory as `parser_project.g4`.

### Step 3: Generate the Parser

Open a terminal in the project directory and execute:

`java -jar antlr-4.13.2-complete.jar -Dlanguage=Java parser_project.g4`

ANTLR generates Java lexer and parser files based on the grammar.

Generated files include:

- `parser_projectLexer.java`
- `parser_projectParser.java`
- `parser_projectListener.java`
- `parser_projectBaseListener.java`

Additional token and metadata files may also be generated.

### Step 4: Compile the Generated Files

On Windows (PowerShell or Command Prompt), execute:

`javac -cp ".;antlr-4.13.2-complete.jar" parser_projectLexer.java parser_projectParser.java parser_projectListener.java parser_projectBaseListener.java`

On macOS or Linux, execute:

`javac -cp ".:antlr-4.13.2-complete.jar" parser_projectLexer.java parser_projectParser.java parser_projectListener.java parser_projectBaseListener.java`

This compiles the generated Java source files.

## 5. Running the Parser

Download the instructor-provided `project_deliverable_1.py` file from Canvas and place it in the project directory.

### Display the Parse Tree as Text

On Windows, run:

`java -cp ".;antlr-4.13.2-complete.jar" org.antlr.v4.gui.TestRig parser_project program -tree project_deliverable_1.py`

On macOS or Linux, run:

`java -cp ".:antlr-4.13.2-complete.jar" org.antlr.v4.gui.TestRig parser_project program -tree project_deliverable_1.py`

The command uses `program` as the grammar's starting rule and prints the resulting parse tree in textual form.

### Display the Parse Tree Graphically

On Windows, run:

`java -cp ".;antlr-4.13.2-complete.jar" org.antlr.v4.gui.TestRig parser_project program -gui project_deliverable_1.py`

On macOS or Linux, run:

`java -cp ".:antlr-4.13.2-complete.jar" org.antlr.v4.gui.TestRig parser_project program -gui project_deliverable_1.py`

The `-gui` option opens a graphical representation of the parse tree.

## 6. Testing Using ANTLR Lab

Alternatively, the parser can be tested without installing ANTLR locally.

ANTLR Lab is available at:

http://lab.antlr.org/

Testing procedure:

1. Open ANTLR Lab in a web browser.
2. Copy the contents of `parser_project.g4` into the grammar editor.
3. Clear the contents of the separate Lexer tab so the combined grammar can be used.
4. Paste the contents of `project_deliverable_1.py` into the input editor.
5. Select `program` as the starting parser rule.
6. Run the parser.
7. Inspect the resulting parse tree and check for syntax errors.

A successful test should generate a parse tree covering the entire input without lexer or parser errors.

## 7. Test Cases

The grammar is designed to handle the instructor-provided sample program and additional variations of supported syntax.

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

Examples of invalid syntax that should be rejected include:

| Input | Reason |
|---|---|
| `123x = 5` | Invalid identifier |
| `x =` | Missing expression |
| `x = [1, 2` | Missing closing bracket |
| `x = 5 +` | Incomplete arithmetic expression |


The GitHub repository retains the README and supporting development files for documentation and continued project development.


