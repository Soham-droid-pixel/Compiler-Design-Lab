#include<stdio.h>
#include<stdlib.h>
#include<string.h>

char input[20];
int pos=0;

void match(char expected){
    if(input[pos]==expected){
        pos++;
    }
    else{
        printf("Error: Expected %c at position %d",expected,pos);
        exit(0);
    }
}
void S(){
    if(input[pos]=='a'){
        match('a');
        S();
        match('b');
    }
}
int main(){
    printf("Enter the string\n");
    scanf("%s",input);
    S();
    if(pos==strlen(input)){
        printf("String is accepted\n");
    }
    else{
        printf("String is rejected\n");
    }
    return 0;
}

