grammar PARSER_PROJECT;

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
