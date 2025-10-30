%{
#include "y.tab.h"
%}

%%

[ \t\n]          ;            // ignore spaces and newlines
[a-zA-Z]+        { yylval = yytext[0]; return ID; }
[0-9]+           { yylval = yytext[0]; return NUM; }

"="              return '=';
"("              return '(';
")"              return ')';
"*"              return '*';
"/"              return '/';
"+"              return '+';
"-"              return '-';

%%

int yywrap() { return 1; }
