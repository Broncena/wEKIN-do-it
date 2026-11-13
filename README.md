# wEKIN-do-it
Parser Project

# Requirements
Python 3.x
ANTLR 4.13.2
Java (required by ANTLR)
ANTLR Python runtime 4.13.2

1. Run
python3 -m pip install antlr4-tools
AND
python3 -m pip install antlr4-python3-runtime==4.13.2

Ensure the antlr4 and antlr4-parse commands are available in your terminal.

2. generate the parser
antlr4 -Dlanguage=Python3 parser_project.g4

3. output the parse tree in terminal
antlr4-parse parser_project.g4 program -tree project_deliverable_1.py

OR

output the parse tree visually
antlr4-parse parser_project.g4 program -gui project_deliverable_1.py
