%{
#include <stdio.h>
%}

DIGIT       [0-9]
LETTER      [a-zA-Z_]
ID          {LETTER}({LETTER}|{DIGIT})*
INTEGER     {DIGIT}+
FLOAT       {DIGIT}+"."{DIGIT}+

%%

"int"       { printf("KEYWORD\n"); }
"float"     { printf("KEYWORD\n"); }
"if"        { printf("KEYWORD\n"); }

{FLOAT}     { printf("FLOATING_POINT\n"); }
{INTEGER}   { printf("INTEGER\n"); }
{ID}        { printf("IDENTIFIER\n"); }

">="        { printf("RELATIONAL_OPERATOR\n"); }
"<="        { printf("RELATIONAL_OPERATOR\n"); }
"=="        { printf("RELATIONAL_OPERATOR\n"); }
"!="        { printf("RELATIONAL_OPERATOR\n"); }
">"         { printf("RELATIONAL_OPERATOR\n"); }
"<"         { printf("RELATIONAL_OPERATOR\n"); }

"&&"        { printf("LOGICAL_OPERATOR\n"); }
"||"        { printf("LOGICAL_OPERATOR\n"); }

"="         { printf("ASSIGNMENT_OPERATOR\n"); }

"+"         { printf("ARITHMETIC_OPERATOR\n"); }
"-"         { printf("ARITHMETIC_OPERATOR\n"); }
"*"         { printf("ARITHMETIC_OPERATOR\n"); }
"/"         { printf("ARITHMETIC_OPERATOR\n"); }

"("         { printf("DELIMITER\n"); }
")"         { printf("DELIMITER\n"); }
"{"         { printf("DELIMITER\n"); }
"}"         { printf("DELIMITER\n"); }
";"         { printf("DELIMITER\n"); }

[ \t\n]+    { }

.           { printf("INVALID\n"); }

%%

int main()
{
    yylex();
    return 0;
}

int yywrap()
{
    return 1;
}
