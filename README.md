# 🛠️ GaelLang — Compilador Completo desde Cero

**GaelLang** es un compilador completo para un lenguaje de programación propio, construido desde cero usando **Flex** y **Bison** sobre C. Cubre todas las fases clásicas de la compilación: análisis léxico, sintáctico, semántico, generación de código intermedio, código máquina y producción de un ejecutable binario real.

---

## 📋 Tabla de Contenidos

- [Descripción](#descripción)
- [Características del Lenguaje](#características-del-lenguaje)
- [Arquitectura del Compilador](#arquitectura-del-compilador)
- [Estructura del Proyecto](#estructura-del-proyecto)
- [Requisitos](#requisitos)
- [Instalación y Compilación](#instalación-y-compilación)
- [Uso](#uso)
- [Ejemplo de Código](#ejemplo-de-código)
- [Fases Implementadas](#fases-implementadas)
- [Roadmap](#roadmap)
- [Autor](#autor)

---

## 📖 Descripción

GaelLang nace como un proyecto académico para comprender de forma práctica el funcionamiento interno de un compilador real. A diferencia de usar herramientas de alto nivel, cada componente fue construido manualmente para reforzar los conceptos de:

- Teoría de lenguajes formales y autómatas
- Gramáticas libres de contexto
- Análisis semántico y sistemas de tipos
- Generación y optimización de código intermedio
- Traducción a arquitectura x86/x64

---

## ✨ Características del Lenguaje

```
// Tipos de dato soportados
int     double     string     short     long

// Estructuras de control
if ( condicion ) { ... }
while ( condicion ) { ... }

// Procedimientos
procedure nombre() { ... }

// Entrada / Salida
read(variable);
out(expresion);

// Operadores aritméticos
+   -   *   /

// Operadores de comparación
==   !=   >   <   >=   <=
```

---

## 🏗️ Arquitectura del Compilador

```
Código Fuente (.txt)
        │
        ▼
┌─────────────────┐
│  Análisis       │  lexicoGael.l  (Flex)
│  Léxico         │  → Tokenización
└────────┬────────┘
         │  Tokens
         ▼
┌─────────────────┐
│  Análisis       │  sintacticoGael.y  (Bison)
│  Sintáctico     │  → Árbol de derivación
└────────┬────────┘
         │  AST / Derivación
         ▼
┌─────────────────┐
│  Análisis       │  → Tabla de símbolos
│  Semántico      │  → Verificación de tipos
└────────┬────────┘
         │  AST validado
         ▼
┌─────────────────┐
│  Código         │  → Instrucciones de 3 direcciones
│  Intermedio     │  → Temporales y etiquetas
└────────┬────────┘
         │  IR (Intermediate Representation)
         ▼
┌─────────────────┐
│  Código         │  → Ensamblador x86/x64
│  Máquina        │  → Asignación de registros
└────────┬────────┘
         │  .asm
         ▼
┌─────────────────┐
│  Ejecutable     │  → Enlazado con GCC/LD
│  Binario        │  → Archivo binario final
└─────────────────┘
```

---

## 📁 Estructura del Proyecto

```
GaelLang/
├── lexicoGael.l             # Analizador léxico (Flex)
├── sintacticoGael.y         # Analizador sintáctico y semántico (Bison)
├── prueba (1).txt           # Programa de prueba en GaelLang
│
├── build/                   # Archivos generados (no editar manualmente)
│   ├── sintacticoGael.tab.c
│   ├── sintacticoGael.tab.h
│   ├── lex.yy.c
│   └── compilador           # Ejecutable del compilador
│
├── output/                  # Salida de la compilación
│   ├── codigoIntermedio.txt
│   ├── codigoMaquina.asm
│   └── programa             # Binario generado del programa fuente
│
└── README.md
```

---

## ⚙️ Requisitos

| Herramienta | Versión mínima | Propósito |
|---|---|---|
| GCC | 9.0+ | Compilar el compilador en C |
| Flex | 2.6+ | Generador de analizador léxico |
| Bison | 3.0+ | Generador de analizador sintáctico |
| Make | 4.0+ | Automatización de la compilación |
| NASM / GCC | — | Ensamblar y enlazar el código máquina generado |

Instalación en sistemas basados en Debian/Ubuntu:

```bash
sudo apt-get install gcc flex bison make nasm
```

---

## 🚀 Instalación y Compilación

**Clonar el repositorio:**

```bash
git clone https://github.com/tu-usuario/GaelLang.git
cd GaelLang
```

**Compilar el compilador:**

```bash
# Generar el analizador sintáctico
bison -d sintacticoGael.y -o build/sintacticoGael.tab.c

# Generar el analizador léxico
flex -o build/lex.yy.c lexicoGael.l

# Compilar todo junto
gcc build/sintacticoGael.tab.c build/lex.yy.c -o build/compilador -lfl
```

O simplemente con Make (si se incluye el Makefile):

```bash
make
```

---

## 💻 Uso

```bash
# Compilar un programa escrito en GaelLang
./build/compilador < mi_programa.txt

# Ver el código intermedio generado
cat output/codigoIntermedio.txt

# Ver el ensamblador generado
cat output/codigoMaquina.asm

# Ejecutar el binario resultante
./output/programa
```

---

## 📝 Ejemplo de Código

El siguiente programa está escrito en **GaelLang** y es válido para el compilador:

```
int a;
int b;
int c;

a = 10;
b = 3;
c = 0;

c = a + b * 2 - 4;

out(c);

if(c > 10){
    out(a);
}

while(a > b){
    a = a - 1;
    b = b + 1;
}

c = (a + b) * (a - b);

out(c);

procedure test(){
    out(a);
    out(b);
}
```

**Código intermedio generado:**

```
Declaracion int a
Declaracion int b
Declaracion int c
a = 10
b = 3
c = 0
t0 = b * 2
t1 = a + t0
t2 = t1 - 4
c = t2
out c
t3 = c > 10
if t3 goto L0
goto L1
L0:
  out a
L1:
L2:
  t4 = a > b
  if t4 goto L3
  goto L4
L3:
  t5 = a - 1
  a = t5
  t6 = b + 1
  b = t6
  goto L2
L4:
```

---

## ✅ Fases Implementadas

| Fase | Estado | Descripción |
|---|---|---|
| Análisis Léxico | ✅ Completo | Tokenización con Flex |
| Análisis Sintáctico | ✅ Completo | Gramática BNF con Bison |
| Tabla de Símbolos | ✅ Completo | Registro de variables y tipos |
| Análisis Semántico | 🔧 En progreso | Verificación de tipos y scope |
| Código Intermedio | 🔧 En progreso | Instrucciones de 3 direcciones |
| Código Máquina | ⬜ Pendiente | Traducción a x86/x64 ASM |
| Ejecutable Binario | ⬜ Pendiente | Enlazado y binario final |

---

## 🗺️ Roadmap

- [x] Analizador léxico completo
- [x] Gramática para expresiones, control de flujo y procedimientos
- [x] Tabla de símbolos básica
- [x] Generación parcial de código intermedio
- [ ] Completar análisis semántico (verificación de tipos, variables no declaradas, scope de procedimientos)
- [ ] Código intermedio ordenado y completo en archivo de salida
- [ ] Generación de código ensamblador x86/x64
- [ ] Asignación de registros
- [ ] Enlazado y generación de binario ejecutable
- [ ] Optimizaciones básicas (eliminación de código muerto, propagación de constantes)
- [ ] Soporte para arreglos y funciones con parámetros

---

## 👤 Autor

**Rodriguez Sanchez Andre Gael **  
Proyecto académico — Compiladores  
Instituto Tecnologico de Tijuana · [2026]

---

## 📄 Licencia

Este proyecto es de uso académico. Libre para estudiar, modificar y extender con fines educativos.
