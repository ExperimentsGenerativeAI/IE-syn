lexer grammar Analex;

// Keywords
// These are defined before the generic ID rule to ensure they are tokenized correctly.
VARIABLES: 'VARIABLES';
INSTRUCTIONS: 'INSTRUCTIONS';

// Operators
PLUS: '+';
MINUS: '-';
MUL: '*';
DIV: '/';
ASSIGN: '=';

// Punctuation
LPAREN: '(';
RPAREN: ')';
SEMI: ';';
COMMA: ',';

// Identifiers (for variable names)
ID: [a-zA-Z][a-zA-Z0-9]*;

// Integer constants
INT: [0-9]+;

// Whitespace (spaces, tabs, newlines) is skipped and ignored by the parser.
WS: [ \t\r\n]+ -> skip;