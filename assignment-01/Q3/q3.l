%{
#include <stdio.h>
#include <stdlib.h>

int keyword_count = 0;
int id_count = 0;
int const_count = 0;
int symbol_count = 0;
%}

%option noyywrap

DIGIT       [0-9]
LETTER      [a-zA-Z_]
ID          {LETTER}({LETTER}|{DIGIT})*
INT_CONST   {DIGIT}+
FLOAT_CONST {DIGIT}+\.{DIGIT}+

%%

"//".*                     { }
"/*"([^*]|\*+[^*/])*\*+"/" { }
[ \t\n\r]+                 { }
\"([^\"\\]|\\.)*\"         { }

"auto"|"break"|"case"|"char"|"const"|"continue"|"default"|"do"|"double"|"else"|"enum"|"extern"|"float"|"for"|"goto"|"if"|"int"|"long"|"register"|"return"|"short"|"signed"|"sizeof"|"static"|"struct"|"switch"|"typedef"|"union"|"unsigned"|"void"|"volatile"|"while" { keyword_count++; }

{ID}                       { id_count++; }
{FLOAT_CONST}              { const_count++; }
{INT_CONST}                { const_count++; }

"+"|"-"|"*"|"/"|"%"|"="|"<"|">"|"!"|"&"|"|"|"^"|"~"|"?"|":"|";"|","|"."|"{"|"}"|"("|")"|"["|"]" { symbol_count++; }

.                          { }

%%

int main(int argc, char **argv) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror("Error opening file");
            return 1;
        }
    } else {
        printf("Usage: ./q3 <input_file.c>\n");
        return 1;
    }

    yylex();

    printf("========================================\n");
    printf("Token Counts Summary\n");
    printf("========================================\n");
    printf("Keywords                    : %d\n", keyword_count);
    printf("Identifiers                 : %d\n", id_count);
    printf("Numeric Constants           : %d\n", const_count);
    printf("Special Symbols & Operators : %d\n", symbol_count);
    printf("========================================\n");

    if (argc > 1) fclose(yyin);
    return 0;
}
