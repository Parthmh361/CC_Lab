%{
#include <stdio.h>
#include <stdlib.h>

int yylex();
void yyerror(const char *s);

int temp = 1;   // temp variable counter

%}

%token ID NUM

%left '+' '-'
%left '*' '/'

%%

stmt : ID '=' expr { printf("%c = t%d\n", $1, $3); }
     ;

expr : expr '+' expr { printf("t%d = t%d + t%d\n", temp, $1, $3); $$ = temp++; }
     | expr '-' expr { printf("t%d = t%d - t%d\n", temp, $1, $3); $$ = temp++; }
     | expr '*' expr { printf("t%d = t%d * t%d\n", temp, $1, $3); $$ = temp++; }
     | expr '/' expr { printf("t%d = t%d / t%d\n", temp, $1, $3); $$ = temp++; }
     | '(' expr ')'  { $$ = $2; }
     | ID            { $$ = temp++; printf("t%d = %c\n", $$, $1); }
     | NUM           { $$ = temp++; printf("t%d = %c\n", $$, $1); }
     ;

%%

void yyerror(const char *s) {
    printf("Error: %s\n", s);
}

int main() {
    printf("Enter expression like a=b+c*d :\n");
    yyparse();
    return 0;
}
