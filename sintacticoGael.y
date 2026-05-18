%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void yyerror(const char *s);
int yylex();
extern int yylineno;

int errores = 0;

#define MAX_VARIABLES 100
#define MAX_STRINGS 100

typedef struct {
    char *nombre;
    char *tipo;
} Simbolo;

typedef struct {
    char *label;
    char *valor;
} Cadena;

Simbolo tabla[MAX_VARIABLES];
Cadena cadenas[MAX_STRINGS];

int total = 0;
int totalStrings = 0;

/* LABELS */
char *labelIfEnd;

char *whileStart;
char *whileEnd;

int labelCount = 0;

char* nuevaLabel(){
    char buffer[20];
    sprintf(buffer,"L%d",labelCount++);
    return strdup(buffer);
}

/* STRINGS */

int stringCount = 0;

char* nuevaStringLabel(){
    char buffer[20];
    sprintf(buffer,"str%d",stringCount++);
    return strdup(buffer);
}

void guardarCadena(char *label, char *valor){
    cadenas[totalStrings].label = strdup(label);
    cadenas[totalStrings].valor = strdup(valor);
    totalStrings++;
}

/* TABLA */

char* buscar(char *nombre){
    for(int i=0;i<total;i++){
        if(strcmp(tabla[i].nombre,nombre)==0)
            return tabla[i].tipo;
    }
    return NULL;
}

void agregar(char *nombre,char *tipo){

    if(buscar(nombre)){
        printf("Error: variable %s ya declarada\n",nombre);
        errores = 1;
        return;
    }

    tabla[total].nombre = strdup(nombre);
    tabla[total].tipo = strdup(tipo);
    total++;
}
%}

%define parse.error verbose

%union{
    char *str;
}

%token <str> IDENTIFICADOR NUMERO CADENA TIPO_DATO COMPARADOR
%token READ OUT IF WHILE PROCEDURE COMA
%token MAS MENOS MULT DIV IGUAL
%token PAREN_ABRE PAREN_CIERRA LLAVE_ABRE LLAVE_CIERRA
%token FIN_INSTRUCCION

%type <str> expresion termino factor condicion

%%

programa:
    lista_instrucciones
;

lista_instrucciones:
    lista_instrucciones instruccion
    | instruccion
;

instruccion:
      declaracion
    | asignacion
    | lectura
    | salida
    | condicional
    | ciclo_while
    | procedimiento
;

/* DECLARACION */

declaracion:
    TIPO_DATO IDENTIFICADOR FIN_INSTRUCCION
    {
        agregar($2,$1);
        printf("; declaracion %s %s\n",$1,$2);
    }
;

/* ASIGNACION */

asignacion:
    IDENTIFICADOR IGUAL expresion FIN_INSTRUCCION
    {
        char *tipo = buscar($1);

        if(tipo && strcmp(tipo,"string")==0){
            printf("mov [%s], rax\n",$1);
        }
        else{
            printf("mov [%s], rax\n",$1);
        }
    }
;

/* READ */

lectura:
    READ PAREN_ABRE IDENTIFICADOR PAREN_CIERRA FIN_INSTRUCCION
    {
        printf("; read %s\n",$3);
    }
;

/* OUT */

salida:
    OUT PAREN_ABRE expresion PAREN_CIERRA FIN_INSTRUCCION
    {
        printf("; out\n");
    }
;

/* IF */

condicional:
    IF PAREN_ABRE condicion PAREN_CIERRA
    {
        labelIfEnd = nuevaLabel();

        printf("jle %s\n", labelIfEnd);
    }

    LLAVE_ABRE lista_instrucciones LLAVE_CIERRA
    {
        printf("%s:\n", labelIfEnd);
    }
;

/* WHILE */

ciclo_while:
    WHILE
    {
        whileStart = nuevaLabel();
        whileEnd = nuevaLabel();

        printf("%s:\n", whileStart);
    }

    PAREN_ABRE condicion PAREN_CIERRA
    {
        printf("jle %s\n", whileEnd);
    }

    LLAVE_ABRE lista_instrucciones LLAVE_CIERRA
    {
        printf("jmp %s\n", whileStart);
        printf("%s:\n", whileEnd);
    }
;

/* PROCEDURE */

procedimiento:

    PROCEDURE IDENTIFICADOR
    {
        printf("%s:\n", $2);
    }

    PAREN_ABRE PAREN_CIERRA
    LLAVE_ABRE lista_instrucciones LLAVE_CIERRA
    {
        printf("ret\n");
    }
;

/* CONDICION */

condicion:
    expresion
    {
        printf("push rax\n");
    }

    COMPARADOR

    expresion
    {
        printf("mov rbx, rax\n");

        printf("pop rax\n");

        printf("cmp rax, rbx\n");

        $$ = strdup($3);
    }
;

/* EXPRESIONES */

expresion:

    termino
    {
        $$ = $1;
    }

    | expresion
    {
        printf("push rax\n");
    }

    MAS termino
    {
        printf("mov rbx, rax\n");
        printf("pop rax\n");

        printf("add rax, rbx\n");
    }

    | expresion
    {
        printf("push rax\n");
    }

    MENOS termino
    {
        printf("mov rbx, rax\n");
        printf("pop rax\n");

        printf("sub rax, rbx\n");
    }
;

termino:

    factor
    {
        $$ = $1;
    }

    | termino
    {
        printf("push rax\n");
    }

    MULT factor
    {
        printf("mov rbx, rax\n");
        printf("pop rax\n");

        printf("imul rax, rbx\n");
    }

    | termino
    {
        printf("push rax\n");
    }

    DIV factor
    {
        printf("mov rbx, rax\n");
        printf("pop rax\n");

        printf("cqo\n");
        printf("idiv rbx\n");
    }
;

factor:

    NUMERO
    {
        char *v = strchr($1,':');
        v++;

        printf("mov rax, %s\n",v);

        $$ = strdup(v);
    }

    | CADENA
    {
        char *label = nuevaStringLabel();

        guardarCadena(label, $1);

        printf("lea rax, [%s]\n", label);

        $$ = strdup(label);
    }

    | IDENTIFICADOR
    {
        printf("mov rax, [%s]\n",$1);

        $$ = strdup($1);
    }

    | PAREN_ABRE expresion PAREN_CIERRA
    {
        $$ = $2;
    }
;

%%

int main(){

    printf("section .data\n\n");

    for(int i=0;i<totalStrings;i++){
        printf("%s db %s,0\n",
               cadenas[i].label,
               cadenas[i].valor);
    }

    printf("\nsection .text\n");
    printf("global _start\n\n");
    printf("_start:\n\n");

    if(yyparse()==0 && errores==0){
        printf("\n; compilacion exitosa\n");
    }

    return 0;
}

void yyerror(const char *s){
    errores = 1;
    printf("Error sintactico linea %d: %s\n",yylineno,s);
}