%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "parser.tab.h"
%}

%%
"START"        { return START; }
"END"          { return END; }
"PRINT"        { return PRINT; }

[0-9]+         { yylval.num = atoi(yytext); return NUMBER; }
[a-zA-Z]+      { yylval.id = strdup(yytext); return ID; }

"="            { return ASSIGN; }
"+"            { return PLUS; }

[ \t\n]+       ;
.              ;
%%

int yywrap() {
    return 1;
}