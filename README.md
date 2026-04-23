# 🚀 Compiler Design DSL Project

## 📌 Overview

This project implements a simple **Domain-Specific Language (DSL) Compiler** using **Flex (Lex)** and **Bison (Yacc)** in C.
It demonstrates the fundamental phases of a compiler including lexical analysis, parsing, AST construction, semantic analysis, and intermediate code generation.

---

## 🧠 Features

* ✔ Lexical Analysis using Flex
* ✔ Syntax Analysis using Bison
* ✔ Basic AST Construction
* ✔ Semantic Analysis (variable validation)
* ✔ Intermediate Code Generation

---

## 🛠️ Tools & Technologies

* C Programming Language
* Flex (Lexical Analyzer Generator)
* Bison (Parser Generator)
* GCC Compiler
* Visual Studio Code

---

## 🏗️ Project Structure

```
Compiler-Design-DSL/

├── docs/
│   ├── compile_steps.png
│   ├── execution_output.png
│   ├── input_sample.png
│   └── Report.pdf
│
├── output/
│   └── output.txt
│
├── src/
│   ├── lexer.l
│   ├── parser.y
│   ├── ast.c
│   ├── semantic.c
│   └── codegen.c
│
├── test/
│   └── input.txt
│
└── README.md
```

---

## ▶️ How to Run

### 1. Generate Parser

```
win_bison -d src/parser.y
```

### 2. Generate Lexer

```
win_flex src/lexer.l
```

### 3. Compile

```
gcc lex.yy.c parser.tab.c src/ast.c src/semantic.c src/codegen.c -o compiler
```

### 4. Execute

```
Get-Content test/input.txt | .\compiler.exe
```

---

## 📥 Sample Input

```
START
a = 5
b = a + 10
PRINT b
END
```

---

## 📤 Sample Output

```
Assignment
AST Node Created: Assignment
Intermediate Code Generated: t = expr

Assignment
AST Node Created: Assignment
Intermediate Code Generated: t = expr

Print Statement
Semantic Analysis: Variable 'b' is valid
AST Node Created: Print

--- Compilation Phases ---
Parsing Successful
AST Constructed Successfully
Semantic Analysis Completed
Intermediate Code Generated
```

---

## 🔄 Compilation Pipeline

```
Source Code
   ↓
Lexical Analysis
   ↓
Syntax Analysis
   ↓
AST Construction
   ↓
Semantic Analysis
   ↓
Intermediate Code Generation
```

---

## 🎯 Key Highlights

* Modular compiler design
* Demonstrates complete compilation workflow
* Beginner-friendly DSL implementation
* Clean and structured output

---

## 👤 Author

**Name:** Atchaya P

**Register Number:** RA2311026050014

---

## 📌 Conclusion

This project successfully demonstrates the core concepts of compiler design by implementing a simple DSL compiler that processes input through multiple compilation phases and generates meaningful intermediate output.
