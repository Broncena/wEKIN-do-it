// This is the grammar I used to test the token recognition.
// Basically, you can type in a single token and it should tokenize it correctly.
grammar ExprParser;
options { tokenVocab=ExprLexer; }

// Just takes one token, just for testing the lexer
program:
id |
assign |
string |
int |
float |
add |
subtract |
multiply |
divide |
modulus |
addasgn |
subasgn |
multasgn |
divasgn |
char |
leftbracket |
rightbracket |
comma |
true |
false
;
    
// I had to create these because I wanted to see what my input was being tokenized as,
//     and the tool only shows what it is parsed as.
id : ID;
assign : ASSIGN;
string : STRING;
int : INT;
float : FLOAT;
add : ADD;
subtract : SUBTRACT;
multiply : MULTIPLY;
divide : DIVIDE;
modulus : MODULUS;
addasgn : ADDASGN;
subasgn : SUBASGN;
multasgn : MULTASGN;
divasgn : DIVASGN;
char : CHAR;
leftbracket : LEFTBRACKET;
rightbracket : RIGHTBRACKET;
comma : COMMA;
true : TRUE;
false : FALSE;

TRUE : 'True'; //placing these over ID for precedence so they aren't mistakenly tokenized as IDs
FALSE : 'False';
ID : [a-zA-Z_][a-zA-Z0-9_]*;
ASSIGN : '=';
STRING : '"'.*?'"'; // had a warning when not including the '?' as it made the '.' greedy
INT : (([1-9][0-9]*) | ('0'+)); // python integers are only able to begin with 0 when they are all 0s
FLOAT : [0-9]*'.'[0-9]*; //python accepts these '0.1, .1, 1. and 001.0'
ADD : '+';
SUBTRACT : '-';
DIVIDE : '/';
MULTIPLY : '*';
MODULUS : '%';
ADDASGN : '+=';
SUBASGN : '-=';
MULTASGN : '*=';
DIVASGN : '/=';
CHAR : ['].['];
LEFTBRACKET : '[';
RIGHTBRACKET : ']';
COMMA : ',';