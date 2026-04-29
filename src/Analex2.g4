lexer grammar Analex2;
/*
================================================================================
II. LEXER RULES
    Every token is defined here, ensuring no textual tokens appear in the
    parser rules above, as required by the problem description.
================================================================================
*/

// Keywords (defined before ID to ensure they are matched first)
VARIABLES     : 'VARIABLES';
INSTRUCTIONS  : 'INSTRUCTIONS';

// Operators
PLUS          : '+';
MINUS         : '-';
MUL           : '*';
DIV           : '/';

// Punctuation
ASSIGN        : '=';
SEMI          : ';';
COMMA         : ',';
LPAREN        : '(';
RPAREN        : ')';

// Identifiers and Constants
ID            : [a-zA-Z][a-zA-Z0-9]*; // Starts with a letter, followed by letters or digits.
INT           : [0-9]+;               // One or more digits.

// Whitespace (to be ignored by the parser)
WS            : [ \t\r\n]+ -> skip;