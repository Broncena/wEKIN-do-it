import argparse
import sys
from pathlib import Path

from antlr4 import CommonTokenStream, InputStream
from antlr4.error.ErrorListener import ErrorListener

from parser_projectLexer import parser_projectLexer
from parser_projectParser import parser_projectParser


class SyntaxErrors(ErrorListener):
    def __init__(self):
        self.messages = []

    def syntaxError(self, recognizer, offendingSymbol, line, column, msg, e):
        self.messages.append(f"line {line}:{column + 1}: {msg}")


def parse_source(source):
    errors = SyntaxErrors()

    lexer = parser_projectLexer(InputStream(source))
    lexer.removeErrorListeners()
    lexer.addErrorListener(errors)

    parser = parser_projectParser(CommonTokenStream(lexer))
    parser.removeErrorListeners()
    parser.addErrorListener(errors)

    try:
        tree = parser.program()
    except IndentationError as error:
        raise ValueError(str(error)) from error

    if errors.messages:
        raise ValueError("\n".join(errors.messages))

    return tree.toStringTree(recog=parser)


def main():
    arguments = argparse.ArgumentParser(
        description="Parse a Python source file."
    )
    arguments.add_argument("filename", type=Path)
    args = arguments.parse_args()

    try:
        source = args.filename.read_text(encoding="utf-8")
        tree = parse_source(source)
    except (OSError, UnicodeError, ValueError) as error:
        print(f"FAIL: {error}", file=sys.stderr)
        return 1

    print(tree)
    return 0


if __name__ == "__main__":
    sys.exit(main())
