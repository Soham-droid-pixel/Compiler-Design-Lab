%{
#include <stdio.h>
int lines = 0, words = 0, chars = 0;
%}

%%

\n { lines++; chars++; }
[ \t]+ { chars += yyleng; }
[^ \t\n]+ { words++; chars += yyleng; }

%%

int main () {
    /* Fixed the \n typos in your printf */
    printf("Enter text (Ctrl+D to end):\n");
    yylex();
    printf("Lines = %d\nWords = %d\nCharacters = %d\n",
           lines, words, chars);
    return 0;
}

int yywrap () { 
    return 1; 
}
/*%%

/* * RULE 1: Match a single newline character (\n).
 * * This rule fires every time the "Enter" key is pressed.
 * * Action:
 * lines++   -> Increment the line counter.
 * chars++   -> Increment the character counter (a newline is a character).
 */
\n { lines++; chars++; }

/* * RULE 2: Match any continuous block of spaces or tabs.
 * * [ \t]   -> A character set matching one space OR one tab.
 * +       -> A quantifier meaning "match ONE OR MORE" of the preceding set.
 * * Action:
 * chars += yyleng; -> 'yyleng' is a special lex variable that stores the
 * length of the matched text (e.g., 3 for "   ").
 * This adds the number of spaces/tabs to the 
 * total character count.
 */
[ \t]+ { chars += yyleng; }

/* * RULE 3: Match a "word".
 * * [^ \t\n] -> A "negated" character set. The '^' at the start means
 * "match any single character that is NOT a space,
 * NOT a tab, and NOT a newline."
 * +         -> A quantifier meaning "match ONE OR MORE" of these
 * non-whitespace characters.
 * * Action: (This was missing from your original code)
 * words++       -> Increment the word counter.
 * chars += yyleng -> Add the length of the word to the character counter.
 */
[^ \t\n]+ { words++; chars += yyleng; }

%%
*/