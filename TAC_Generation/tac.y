%{
#include <math.h>
#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>

/* --- FIX 1: ADDED PROTOTYPES --- */
int yylex(void);
int yyerror(const char *s);
/* --------------------------------- */

int var_cnt = 0;
char iden[20];
%}

/* Define tokens */
%token digit
%token id

/* Set operator precedence (all left-associative) */
%left '+' '-'
%left '*' '/'

/* Define the start symbol */
%start S

%%

/* --- FIX 2: UPDATED GRAMMAR TO ALLOW MULTIPLE LINES --- */
S : /* empty */
  | S E '\n' { printf("\nThree Address Code generation completed.\n"); }
  | S '\n'   /* Allows for blank lines */
  ;

E : E '+' T {
      ++var_cnt;
      printf("t%d = t%d + t%d\n", var_cnt, $1, $3);
      $$ = var_cnt;
    }
  | E '-' T {
      ++var_cnt;
      printf("t%d = t%d - t%d\n", var_cnt, $1, $3);
      $$ = var_cnt;
    }
  | T { $$ = $1; }
  ;

T : T '*' F {
      ++var_cnt;
      printf("t%d = t%d * t%d\n", var_cnt, $1, $3);
      $$ = var_cnt;
    }
  | T '/' F {
      ++var_cnt;
      printf("t%d = t%d / t%d\n", var_cnt, $1, $3);
      $$ = var_cnt;
    }
  | F { $$ = $1; }
  ;

F : '(' E ')' { $$ = $2; }
  | id {
      ++var_cnt;
      printf("t%d = %s\n", var_cnt, iden);
      $$ = var_cnt;
    }
  | digit {
      ++var_cnt;
      printf("t%d = %d\n", var_cnt, yylval);
      $$ = var_cnt;
    }
  ;

%%

int main ()
{
    var_cnt = 0;
    printf ("Enter an arithmetic expression (Ctrl+D to end):\n") ;
    yyparse (); 
    return 0;
}

int yyerror (const char *s)
{
    printf ("Syntax Error!\n");
    return 0;
}