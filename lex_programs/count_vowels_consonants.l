%{
    #include<stdio.h>
    int vowels=0, consonants=0;
%}

%%
[aeiouAEIOU] {vowels++;}
[a-zA-Z]     {consonants++;}
\n           {}
.            {}
%%
int main(){
    printf("Enter the text:\n");
    yylex();
    printf("No of vowels:%d\n",vowels);
    printf("No of consonants:%d\n",consonants);
    return 0;
}
int yywrap(){
    return 1;
}