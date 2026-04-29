parser grammar Anasint;
options{
   tokenVocab=Analex;
   }


/*
 * ==================================
 *          PARSER RULES
 * ==================================
 */

// The root rule, representing a complete INTEXP program.
// A program consists of a variable declaration section followed by an instruction section.
program: var_section instruction_section EOF;

// The variable declaration section.
// It starts with the 'VARIABLES' keyword, followed by a comma-separated list
// of one or more identifiers, and ends with a semicolon.
// The pattern `ID (COMMA ID)*` correctly handles lists like 'x' and 'x, y, z'
// while rejecting invalid lists with trailing commas like 'x, y,'.
var_section: VARIABLES ID (COMMA ID)* SEMI;

// The instruction section.
// It starts with the 'INSTRUCTIONS' keyword, followed by zero or more
// assignment statements.
instruction_section: INSTRUCTIONS assignment*;

// An assignment statement.
// It consists of a variable (ID), an assignment operator, an expression,
// and is terminated by a semicolon.
assignment: ID ASSIGN expression SEMI;

// The expression grammar is structured to handle operator precedence and associativity.
// Precedence: `*`, `/` are higher than `+`, `-`.
// Associativity: All operators are left-associative.

// The 'expression' rule handles the lowest precedence operators: addition and subtraction.
// The recursive structure `term (op term)*` ensures left-associativity.
expression
    : term ( (PLUS | MINUS) term )*
    ;

// The 'term' rule handles the higher precedence operators: multiplication and division.
term
    : factor ( (MUL | DIV) factor )*
    ;

// The 'factor' rule handles the atomic operands of an expression.
// The order of alternatives is important: `ID LPAREN RPAREN` must be checked
// before the more general `ID` to correctly parse pre-assigned variables like `z()`.
factor
    : INT                      // An integer constant, e.g., 7
    | ID LPAREN RPAREN         // A pre-assigned variable, e.g., z()
    | ID                       // A regular variable, e.g., z
    | LPAREN expression RPAREN // A sub-expression in parentheses, e.g., (x+1)
    ;



