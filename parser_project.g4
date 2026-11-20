grammar parser_project;

program
    : NEWLINE* (assignment NEWLINE+)* assignment? NEWLINE* EOF;

assignment : ID assignmentOperator expression;

assignmentOperator : ASSIGN
    | ADDASGN
    | SUBASGN
    | MULTASGN
    | DIVASGN;

expression : additive ;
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
