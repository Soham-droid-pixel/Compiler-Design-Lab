%{
#include <stdio.h>
#include <stdlib.h>
#include "tac.tab.h" /* Use the header from bison */

/* Make these variables available to the yacc file */
extern int yylval ; 
extern char iden[20];
%}

/* Define names for patterns */
d [0-9]+
a [a-zA-Z]+

%%

{d}     { yylval = atoi(yytext); return digit; }
{a}     { strcpy(iden, yytext); yylval = 1; return id; }
[\t]    { ; } /* Skip whitespace */
\n      { return '\n'; }
.       { return yytext[0]; } /* Return operators, parentheses */

%%

int yywrap(void) {
    return 1; /* Signal that this is the end */
}