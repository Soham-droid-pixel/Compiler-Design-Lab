%{
    #include<stdio.h>
    int operands=0 , operators=0;
%}
%%
[-*+^!%/<>] {operators++;}
[0-9]+ {operands++;}
[a-zA-Z_][a-zA-Z0-9_]* {operands++;}
[\n\t]     {}
.          {}
%%
int main(){
    printf("Enter operations:\n");
    yylex();
    printf("No of operands=%d\n,No of operators=%d\n",operands,operators);
    return 0;
}
int yywrap(){
    return 1;
}