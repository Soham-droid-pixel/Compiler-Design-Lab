%{
    #include<stdio.h>
    #include<stdlib.h>
    int yylex();
    void yyerror(char *s);
%}
%token NUMBER 
%left '+' '-'
%left '*' '/'
%start input
%%
input
    :/* empty*/
    |input line
    ;
line
    :expr '\n' {printf("%d\n",$1);}
    |'\n'
    ;
expr
    :expr '+' expr {$$=$1+$3;}
    |expr '-' expr {$$=$1-$3;}
    |expr '*' expr {$$=$1*$3;}
    |expr '/' expr {
        if($3==0)
        {
            printf("Division by zero\n");
            $$=0;
        }
        else{
            $$=$1/$3;

        }
    }
    |'(' expr ')' {$$=$2;}
    |NUMBER {$$=$1;}
    ;
%%
int main(void){
    printf("Enter expression:\n");
    yyparse();
    return 0;
}
void yyerror(char *s){
    printf("Syntax error:%s\n",s);
}