%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int line_num = 1;

// Data structure to store tokens as required
typedef struct {
    char type[30];
    char lexeme[100];
    int line;
} Token;

Token tokens[1000];
int token_count = 0;

void add_token(const char* type, const char* lexeme) {
    if (token_count >= (int)(sizeof(tokens) / sizeof(tokens[0]))) {
        fprintf(stderr, "Error: token capacity exceeded at line %d\n", line_num);
        exit(EXIT_FAILURE);
    }
    strncpy(tokens[token_count].type, type, sizeof(tokens[token_count].type) - 1);
    tokens[token_count].type[sizeof(tokens[token_count].type) - 1] = '\0';
    strncpy(tokens[token_count].lexeme, lexeme, sizeof(tokens[token_count].lexeme) - 1);
    tokens[token_count].lexeme[sizeof(tokens[token_count].lexeme) - 1] = '\0';
    tokens[token_count].line = line_num;
    token_count++;
}
%}

%option noyywrap

/* Regular Definitions */
DIGIT       [0-9]
LETTER      [a-zA-Z_]
ID          {LETTER}({LETTER}|{DIGIT})*
INT_CONST   {DIGIT}+
FLOAT_CONST {DIGIT}+\.{DIGIT}+
STR_LITERAL \"([^\"\\]|\\.)*\"

%%

"//".*                     { /* Skip single-line comments */ }
"/*"([^*]|\*+[^*/])*\*+"/" { 
                             // Skip multi-line comments and update line count
                             for(int i = 0; yytext[i] != '\0'; i++) {
                                 if(yytext[i] == '\n') line_num++;
                             }
                           }

"int"|"float"|"void"|"if"|"else"|"return"|"while"|"for"  { add_token("Keyword", yytext); }

{ID}                       { add_token("Identifier", yytext); }
{INT_CONST}                { add_token("Integer Constant", yytext); }
{FLOAT_CONST}              { add_token("Float Constant", yytext); }
{STR_LITERAL}              { add_token("String Literal", yytext); }

"+"|"-"|"*"|"/"|"="|"<="|">="|"=="|"!="|"<"|">"  { add_token("Operator", yytext); }
"{"|"}"|"("|")"|";"|","|"["|"]"                  { add_token("Delimiter", yytext); }

[ \t\r]+                   { /* Skip whitespace */ }
\n                         { line_num++; }

\"([^\"\\]|\\.)*           { printf("Error: Unterminated string literal at line %d\n", line_num); }
.                          { printf("Error: Invalid token '%s' at line %d\n", yytext, line_num); }

%%

int main(int argc, char **argv) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror("Error opening file");
            return 1;
        }
    } else {
        printf("Usage: ./q2 <input_file.c>\n");
        return 1;
    }

    yylex();

    printf("\n%-20s | %-30s | %-10s\n", "Token Type", "Lexeme", "Line Number");
    printf("----------------------------------------------------------------------\n");
    for (int i = 0; i < token_count; i++) {
        printf("%-20s | %-30s | %-10d\n", tokens[i].type, tokens[i].lexeme, tokens[i].line);
    }

    if (argc > 1) fclose(yyin);
    return 0;
}
