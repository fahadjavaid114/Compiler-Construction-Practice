%{
#include <stdio.h>
%}

%%
(int|INT)  {printf("Data Type = %s\n", yytext); }
(main|return)     {printf("Keyword = %s\n", yytext); }
[0-9]+  { printf("NUMBER = %s\n", yytext); }
[-+*/=]   { printf("Operator = %s\n",yytext); }
[A-Za-z]+   {printf("Identifire = %s\n", yytext); }
[,;]     {printf("Seprator = %s\n", yytext); }

%%

int yywrap(void){
  return 1;
}


int main()
{
    yylex();

    return 0;
}
