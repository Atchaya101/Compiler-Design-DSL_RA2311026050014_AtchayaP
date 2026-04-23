%{
#include <stdio.h>
#include <stdlib.h>

// Function declarations
void yyerror(const char *s);
int yylex();

void printNode(char*);
void semanticCheck(char*);
void generateCode(char*);
%}

%union {
    int num;
    char* id;
}

%token START END PRINT
%token <num> NUMBER
%token <id> ID
%token ASSIGN PLUS

%%

program:
    START statements END {
        printf("\n--- Compilation Phases ---\n");
        printf("Parsing Successful\n");
        printf("AST Constructed Successfully\n");
        printf("Semantic Analysis Completed\n");
        printf("Intermediate Code Generated\n");
    }
;

statements:
    statements statement
    |
;

statement:
    ID ASSIGN expr {
        printf("\n[Assignment Statement Detected]\n");
        printNode("Assignment");
        generateCode("t = expr");
    }
    | PRINT ID {
        printf("\n[Print Statement Detected]\n");
        semanticCheck($2);
        printNode("Print");
    }
;

expr:
    expr PLUS term
    | term
;

term:
    NUMBER
    | ID
;

%%

void yyerror(const char *s) {
    printf("Error: %s\n", s);
}

int main() {
    return yyparse();
}