grammar parser_project;

tokens { INDENT, DEDENT }

@lexer::members {
def _indent_token(self, token_type, anchor, text):
    from antlr4.Token import CommonToken, Token

    t = CommonToken(
        self._tokenFactorySourcePair,
        token_type,
        Token.DEFAULT_CHANNEL,
        anchor.start,
        anchor.start - 1
    )
    t.line = anchor.line
    t.column = anchor.column
    t.text = text
    return t

def nextToken(self):
    from parser_projectParser import parser_projectParser as Parser
    from antlr4.Token import Token

    if not hasattr(self, "_indent_levels"):
        self._indent_levels = [0]
        self._indent_queue = []
        self._at_line_start = True

    if self._indent_queue:
        return self._indent_queue.pop(0)

    token = super().nextToken()

    # Close remaining indentation levels at EOF.
    if token.type == Token.EOF:
        if len(self._indent_levels) > 1:
            if not self._at_line_start:
                self._indent_queue.append(
                    self._indent_token(self.NEWLINE, token, "\n")
                )

            while len(self._indent_levels) > 1:
                self._indent_levels.pop()
                self._indent_queue.append(
                    self._indent_token(Parser.DEDENT, token, "")
                )

            self._indent_queue.append(token)
            return self._indent_queue.pop(0)

        return token

    # A newline begins a new potential indentation level.
    if token.type == self.NEWLINE:
        self._at_line_start = True
        return token

    if not self._at_line_start:
        return token

    self._at_line_start = False

    # Count leading whitespace, including Python tab expansion.
    indent = 0
    if token.column > 0:
        spaces = self._input.getText(
            token.start - token.column,
            token.start - 1
        )

        for ch in spaces:
            if ch == '\t':
                indent += 8 - (indent % 8)
            else:
                indent += 1



    previous = self._indent_levels[-1]

    if indent > previous:
        self._indent_levels.append(indent)
        self._indent_queue.append(token)
        return self._indent_token(Parser.INDENT, token, "")

    if indent < previous:
        while (
            len(self._indent_levels) > 1
            and indent < self._indent_levels[-1]
        ):
            self._indent_levels.pop()
            self._indent_queue.append(
                self._indent_token(Parser.DEDENT, token, "")
            )
        if indent != self._indent_levels[-1]:
            raise IndentationError(
                f"Invalid indentation at line {token.line}"
            )

        self._indent_queue.append(token)
        return self._indent_queue.pop(0)

    return token
}

program : (NEWLINE | statement)* assignment? EOF;

statement : simpleStatement
    | compoundStatment;

simpleStatement
    : (assignment | breakStatement | continueStatement) NEWLINE;

breakStatement
    : BREAK;

continueStatement
    : CONTINUE;

compoundStatment
    : ifStatement
    | whileStatement
    | forStatement;

whileStatement
    : WHILE conditional COLON block;

forStatement
    : FOR ID IN (rangeExpression | expression) COLON block;

ifStatement
    : IF conditional COLON block (ELIF conditional COLON block)* (ELSE COLON block)? ;

conditional : expression;

orExpression
    : andExpression (OR andExpression)*;

andExpression
    : notExpression (AND notExpression)*;

notExpression
    : NOT notExpression
    | comparison;

rangeExpression
    : RANGE LPAREN expression
      (COMMA expression (COMMA expression)?)?
      RPAREN;

comparison
    : additive (condition additive)*;

condition: LE
    | GE
    | EQ
    | NE
    | LT
    | GT
    | IN;

block: NEWLINE+ INDENT (statement | NEWLINE)+ DEDENT;

//Added this reusable indented block for rest of work
indentedBlock
    : NEWLINE+ INDENT (assignment NEWLINE+)+ DEDENT;

assignment : ID assignmentOperator expression;

assignmentOperator : ASSIGN
    | ADDASGN
    | SUBASGN
    | MULTASGN
    | DIVASGN;

expression : orExpression;
additive : multiplicative ((ADD | SUBTRACT) multiplicative)* ;
multiplicative : unary ((MULTIPLY | DIVIDE | MODULUS) unary)* ;
unary : (ADD | SUBTRACT) unary | atom;

atom : INT
    | FLOAT
    | STRING
    | TRUE
    | FALSE
    | ID 
    | listLiteral
    | LPAREN expression RPAREN;

listLiteral : LEFTBRACKET (expression (COMMA expression)*) ? RIGHTBRACKET ;

COMMENT_SINGLE_LINE : '#' ~[\r\n]* -> skip ;
COMMENT_MULTI_LINE : ['][']['] .*? ['][']['] -> skip ;
TRUE : 'True'; //placing these over ID for precedence so they aren't mistakenly tokenized as IDs
FALSE : 'False';
IF : 'if';
ELIF : 'elif';
ELSE : 'else';
WHILE : 'while';
FOR : 'for';
IN : 'in';
AND : 'and';
OR : 'or';
NOT : 'not';
ID : [a-zA-Z_][a-zA-Z0-9_]*;
LE : '<=';
GE : '>=';
EQ : '==';
NE : '!=';
LT : '<';
GT : '>';
ASSIGN : '=';
INT : (([1-9][0-9]*) | ('0'+)); // python integers are only able to begin with 0 when they are all 0s
FLOAT : [0-9]+'.'[0-9]*
    | '.' [0-9]+; //python accepts these '0.1, .1, 1. and 001.0'
ADD : '+';
SUBTRACT : '-';
DIVIDE : '/';
MULTIPLY : '*';
MODULUS : '%';
ADDASGN : '+=';
SUBASGN : '-=';
MULTASGN : '*=';
DIVASGN : '/=';
STRING
    : '"' ~["\\\r\n]* '"'
    | '\'' ~['\\\r\n]* '\''; // python does not have seperate char literal; all are strings
LEFTBRACKET : '[';
RIGHTBRACKET : ']';
LPAREN: '(';
RPAREN: ')';
COMMA : ',';
COLON : ':';
WS : [ \t]+ -> skip;
NEWLINE : '\r'? '\n';
RANGE : 'range';
BREAK : 'break';
CONTINUE : 'continue';
