%{
#include "sintacticoGael.tab.h"
#include <string.h>
#include <stdlib.h>
%}

%option noyywrap
%option yylineno

%%

"int"|"double"|"string"|"short"|"long" {
    yylval.str = strdup(yytext);
    return TIPO_DATO;
}

"read"     { return READ; }
"out"      { return OUT; }
"if"       { return IF; }
"while"    { return WHILE; }
"procedure" { return PROCEDURE; }

"=="|"!="|">="|"<="|">"|"<" {
    yylval.str = strdup(yytext);
    return COMPARADOR;
}

"+" { return MAS; }
"-" { return MENOS; }
"*" { return MULT; }
"/" { return DIV; }

"=" { return IGUAL; }

"(" { return PAREN_ABRE; }
")" { return PAREN_CIERRA; }

"{" { return LLAVE_ABRE; }
"}" { return LLAVE_CIERRA; }

";" { return FIN_INSTRUCCION; }
"," { return COMA; }

[0-9]+\.[0-9]+ {
    char buf[100];
    sprintf(buf,"double:%s",yytext);
    yylval.str = strdup(buf);
    return NUMERO;
}

[0-9]+ {
    char buf[100];
    sprintf(buf,"int:%s",yytext);
    yylval.str = strdup(buf);
    return NUMERO;
}

\"([^\"\\]|\\.)*\" {
    yylval.str = strdup("string");
    return CADENA;
}

[a-zA-Z_][a-zA-Z0-9_]* {
    yylval.str = strdup(yytext);
    return IDENTIFICADOR;
}

[ \t\r]+ ;
\n ;

. {
    printf("ERROR LEXICO: '%s' en linea %d\n", yytext, yylineno);
}

%%
