%{
#include <stdio.h>
%}

%option noyywrap

%%

"//".*                     { }
"/*"([^*]|\*+[^*/])*\*+"/" { }
\"([^\"\\]|\\.)*\"         { ECHO; }
.|\n                       { ECHO; }

%%

int main(int argc, char **argv) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror("Error opening file");
            return 1;
        }
    } else {
        printf("Usage: ./q4 <input_file.c>\n");
        return 1;
    }

    yylex();

    if (argc > 1) fclose(yyin);
    return 0;
}
