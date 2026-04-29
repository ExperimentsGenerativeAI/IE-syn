parser grammar Anasint2;
options{
   tokenVocab=Analex2;
   }

/*
================================================================================
I. PARSER RULES
   The top-level rule is 'program', which defines the overall structure.
================================================================================
*/

// A program consists of a variable section followed by an instruction section.
program
    : var_section instr_section EOF
    ;

// The variable declaration section starts with the 'VARIABLES' keyword.
var_section
    : VARIABLES var_list SEMI
    ;

// A variable list is one or more identifiers, separated by commas.
var_list
    : ID (COMMA ID)*
    ;

// The instruction section starts with the 'INSTRUCTIONS' keyword.
instr_section
    : INSTRUCTIONS assignment+
    ;

// An assignment gives a variable the value of an expression.
assignment
    : ID ASSIGN expression SEMI
    ;

/*
Expression rules are defined recursively to handle operator precedence.
- 'expression' handles the lowest precedence operators: + and -
- 'mult_expr' handles the next level: * and /
- 'factor' handles the highest precedence items (base cases and parentheses)
This structure directly implements the required recursive design.
*/

// Handles addition and subtraction (left-associative).
expression
    : mult_expr ( (PLUS | MINUS) mult_expr )*
    ;

// Handles multiplication and division (left-associative).
mult_expr
    : factor ( (MUL | DIV) factor )*
    ;

// Base cases for the recursion.
factor
    : LPAREN expression RPAREN // (1) Sub-expression in parentheses
    | pre_assigned_var       // (2) Pre-assigned variable, e.g., z()
    | ID                     // (3) Regular variable, e.g., x
    | INT                    // (4) Integer constant, e.g., 7
    ;

// A pre-assigned variable is an identifier followed by empty parentheses.
pre_assigned_var
    : ID LPAREN RPAREN
    ;


