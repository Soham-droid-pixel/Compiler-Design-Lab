# Compiler Design Practicals

A comprehensive collection of compiler design laboratory programs implementing lexical analysis, syntax analysis, parsing, and intermediate code generation using Lex, Yacc/Bison, and C.

## 📋 Table of Contents

- [Overview](#overview)
- [Prerequisites](#prerequisites)
- [Project Structure](#project-structure)
- [Programs](#programs)
  - [Lex Programs](#lex-programs)
  - [Yacc Programs](#yacc-programs)
  - [TAC Generation](#tac-generation)
  - [Recursive Descent Parser](#recursive-descent-parser)
- [Installation & Setup](#installation--setup)
- [Compilation & Execution](#compilation--execution)
- [Usage Examples](#usage-examples)
- [Tools Used](#tools-used)

---

## 🔍 Overview

This repository contains practical implementations of fundamental compiler design concepts including:

- **Lexical Analysis** using Lex/Flex
- **Syntax Analysis** using Yacc/Bison
- **Three Address Code (TAC)** generation
- **Recursive Descent Parsing**
- **Calculator Implementation** with error handling

---

## 📦 Prerequisites

### Required Tools:
- **GCC Compiler** (MinGW/MSYS2 for Windows)
- **Flex** (Fast Lexical Analyzer)
- **Bison/Yacc** (Parser Generator)

### Installation on Windows:

**Option 1: Using Winget**
```powershell
winget install WinFlexBison.win_flex_bison
```

**Option 2: Manual Installation**
```powershell
# Download WinFlexBison
Invoke-WebRequest -Uri "https://github.com/lexxmark/winflexbison/releases/download/v2.5.25/win_flex_bison-2.5.25.zip" -OutFile "$env:TEMP\winflexbison.zip"

# Extract
Expand-Archive -Path "$env:TEMP\winflexbison.zip" -DestinationPath "C:\winflexbison" -Force

# Add to PATH (temporary)
$env:Path += ";C:\winflexbison"
```

---

## 📁 Project Structure

```
compiler_design practicals/
│
├── lex_programs/                      # Lexical Analysis Programs
│   ├── count_vowels_consonants.l      # Count vowels and consonants
│   ├── count_operators_operands.l     # Count operators and operands
│   ├── count_lines_words_chars.l      # Count lines, words, and characters
│   └── *.exe                          # Compiled executables
│
├── yacc_programs/                     # Syntax Analysis Programs
│   ├── calc.l                         # Calculator lexer
│   ├── calc.y                         # Calculator parser
│   ├── calc.tab.c                     # Generated parser
│   ├── calc.tab.h                     # Generated header
│   ├── lex.yy.c                       # Generated lexer
│   └── calc.exe                       # Calculator executable
│
├── TAC_Generation/                    # Three Address Code Generator
│   ├── tac.l                          # TAC lexer
│   ├── tac.y                          # TAC parser
│   ├── tac.tab.c                      # Generated parser
│   ├── tac.tab.h                      # Generated header
│   ├── lex.yy.c                       # Generated lexer
│   └── tac.exe                        # TAC executable
│
├── rdp/                               # Recursive Descent Parser
│   ├── rdp.c                          # Parser for grammar S → aSb | ε
│   └── rdp.exe                        # RDP executable
│
├── .vscode/                           # VS Code configuration
│   └── tasks.json                     # Build tasks
│
├── README.md                          # This file
└── .gitignore                         # Git ignore rules
```

---

## 🚀 Programs

### Lex Programs

#### 1. Count Vowels and Consonants
**File:** `lex_programs/count_vowels_consonants.l`

**Description:** Analyzes input text and counts the number of vowels and consonants.

**Features:**
- Recognizes both uppercase and lowercase vowels (A, E, I, O, U)
- Counts all alphabetic characters as vowels or consonants
- Ignores non-alphabetic characters

**Grammar Rules:**
```lex
[aeiouAEIOU]  → vowel
[a-zA-Z]      → consonant
```

---

#### 2. Count Operators and Operands
**File:** `lex_programs/count_operators_operands.l`

**Description:** Counts operators and operands in mathematical expressions.

**Features:**
- Recognizes arithmetic operators: `+`, `-`, `*`, `/`, `^`, `%`, `!`, `<`, `>`
- Counts numeric operands (integers)
- Counts identifier operands (variable names)

**Grammar Rules:**
```lex
[-*+^!%/<>]                → operator
[0-9]+                     → numeric operand
[a-zA-Z_][a-zA-Z0-9_]*     → identifier operand
```

---

#### 3. Count Lines, Words, and Characters
**File:** `lex_programs/count_lines_words_chars.l`

**Description:** Analyzes text and counts lines, words, and total characters (similar to `wc` command).

**Features:**
- Counts newline characters as lines
- Counts continuous non-whitespace sequences as words
- Counts all characters including whitespace

**Grammar Rules:**
```lex
\n         → line + character
[ \t]+     → characters (whitespace)
[^ \t\n]+  → word + characters
```

---

### Yacc Programs

#### 4. Calculator with Expression Parsing
**Files:** `yacc_programs/calc.l`, `yacc_programs/calc.y`

**Description:** A complete calculator implementing arithmetic operations with operator precedence and error handling.

**Features:**
- Basic operations: addition (+), subtraction (-), multiplication (*), division (/)
- Operator precedence: `*`, `/` have higher precedence than `+`, `-`
- Parenthesized expressions support
- Division by zero error handling
- Interactive REPL (Read-Eval-Print Loop)

**Grammar:**
```yacc
input → input line | ε
line  → expr '\n' | '\n'
expr  → expr '+' expr | expr '-' expr 
      | expr '*' expr | expr '/' expr
      | '(' expr ')' | NUMBER
```

**Example:**
```
Input: 3 + 5 * 2
Output: 13

Input: (10 - 2) / 4
Output: 2
```

---

### TAC Generation

#### 5. Three Address Code Generator
**Files:** `TAC_Generation/tac.l`, `TAC_Generation/tac.y`

**Description:** Generates Three Address Code (TAC) for arithmetic expressions, a fundamental intermediate representation in compilers.

**Features:**
- Converts infix expressions to TAC
- Supports identifiers and numeric constants
- Handles operator precedence
- Generates temporary variables (t1, t2, t3, ...)

**Grammar:**
```yacc
E → E '+' T | E '-' T | T
T → T '*' F | T '/' F | F
F → '(' E ')' | id | digit
```

**Example:**
```
Input: a + b * c

Output:
t1 = b
t2 = c
t3 = t1 * t2
t4 = a
t5 = t4 + t3

Three Address Code generation completed.
```

**Another Example:**
```
Input: (x + y) * (a - b)

Output:
t1 = x
t2 = y
t3 = t1 + t2
t4 = a
t5 = b
t6 = t4 - t5
t7 = t3 * t6

Three Address Code generation completed.
```

---

### Recursive Descent Parser

#### 6. RDP for Context-Free Grammar
**File:** `rdp/rdp.c`

**Description:** A hand-written recursive descent parser for the grammar **S → aSb | ε** (language of equal a's and b's in proper nesting).

**Features:**
- Validates strings like: `ab`, `aabb`, `aaabbb`
- Rejects invalid strings like: `ba`, `aab`, `aba`
- Implements predictive parsing without backtracking

**Grammar:**
```
S → aSb | ε
```

**Language:** L = {aⁿbⁿ | n ≥ 0}

**Examples:**
```
Input: aabb
Output: String is accepted

Input: aaabbb
Output: String is accepted

Input: aab
Output: String is rejected

Input: (empty string)
Output: String is accepted
```

---

## 🛠️ Installation & Setup

### Step 1: Clone or Download the Repository
```bash
cd "C:\Users\soham\OneDrive\Desktop\"
```

### Step 2: Ensure Tools are Installed
```powershell
# Check GCC
gcc --version

# Check Flex (or win_flex)
flex --version
# OR
win_flex --version

# Check Bison (or win_bison)
bison --version
# OR
win_bison --version
```

---

## ⚙️ Compilation & Execution

### Lex Programs

**General Compilation:**
```bash
cd lex_programs
flex program_name.l          # Generate lex.yy.c
gcc lex.yy.c -o program.exe  # Compile to executable
.\program.exe                # Run
```

**Specific Examples:**

**1. Vowels & Consonants:**
```bash
cd lex_programs
flex count_vowels_consonants.l
gcc lex.yy.c -o count_vowels_consonants.exe
.\count_vowels_consonants.exe
```

**2. Operators & Operands:**
```bash
cd lex_programs
flex count_operators_operands.l
gcc lex.yy.c -o count_operators_operands.exe
.\count_operators_operands.exe
```

**3. Lines, Words, Characters:**
```bash
cd lex_programs
flex count_lines_words_chars.l
gcc lex.yy.c -o count_lines_words_chars.exe
.\count_lines_words_chars.exe
```

---

### Yacc Programs

**Calculator Compilation:**
```bash
cd yacc_programs
bison -d calc.y              # Generate calc.tab.c and calc.tab.h
flex calc.l                  # Generate lex.yy.c
gcc calc.tab.c lex.yy.c -o calc.exe
.\calc.exe
```

**Using Windows Tools:**
```bash
cd yacc_programs
win_bison -d calc.y
win_flex calc.l
gcc calc.tab.c lex.yy.c -o calc.exe
.\calc.exe
```

---

### TAC Generation

```bash
cd TAC_Generation
bison -d tac.y               # Generate tac.tab.c and tac.tab.h
flex tac.l                   # Generate lex.yy.c
gcc tac.tab.c lex.yy.c -o tac.exe
.\tac.exe
```

**Using Windows Tools:**
```bash
cd TAC_Generation
win_bison -d tac.y
win_flex tac.l
gcc tac.tab.c lex.yy.c -o tac.exe
.\tac.exe
```

---

### Recursive Descent Parser

```bash
cd rdp
gcc rdp.c -o rdp.exe
.\rdp.exe
```

---

## 📝 Usage Examples

### Example 1: Count Vowels and Consonants
```
PS> .\count_vowels_consonants.exe
Enter the text:
Hello World
^D  (Press Ctrl+D or Ctrl+Z on Windows)
No of vowels: 3
No of consonants: 7
```

### Example 2: Calculator
```
PS> .\calc.exe
Enter expression:
5 + 3
8
10 * 2 - 5
15
(4 + 6) / 2
5
10 / 0
Division by zero
0
^D  (Ctrl+D to exit)
```

### Example 3: TAC Generator
```
PS> .\tac.exe
Enter an arithmetic expression (Ctrl+D to end):
a + b * c
t1 = b
t2 = c
t3 = t1 * t2
t4 = a
t5 = t4 + t3

Three Address Code generation completed.
```

### Example 4: Recursive Descent Parser
```
PS> .\rdp.exe
Enter the string
aabb
String is accepted

PS> .\rdp.exe
Enter the string
aab
Error: Expected b at position 3
```

---

## 🔧 Tools Used

| Tool | Purpose | Version |
|------|---------|---------|
| **GCC** | C Compiler | 14.2.0 (MSYS2) |
| **Flex** | Lexical Analyzer Generator | 2.5.4+ |
| **Bison/Yacc** | Parser Generator | 3.0+ |
| **VS Code** | Code Editor | Latest |
| **Windows PowerShell** | Command Line Interface | 5.1+ |

---

## 📚 Learning Outcomes

After completing these practicals, you will understand:

1. **Lexical Analysis**: Pattern matching, token recognition, regular expressions
2. **Syntax Analysis**: Context-free grammars, parsing, syntax trees
3. **Operator Precedence**: Left/right associativity, precedence rules
4. **Error Handling**: Syntax errors, semantic errors (division by zero)
5. **Intermediate Code Generation**: Three Address Code, temporary variables
6. **Parsing Techniques**: Recursive descent parsing, predictive parsing
7. **Compiler Tools**: Using Lex/Flex and Yacc/Bison

---

## 📖 References

- **Aho, Sethi, Ullman** - *Compilers: Principles, Techniques, and Tools* (Dragon Book)
- [Flex Manual](https://westes.github.io/flex/manual/)
- [Bison Manual](https://www.gnu.org/software/bison/manual/)
- [Compiler Design Tutorial - GeeksforGeeks](https://www.geeksforgeeks.org/compiler-design-tutorials/)

---

## 👨‍💻 Author

**Soham**  
Compiler Design Laboratory Practicals

---

## 📄 License

This project is created for educational purposes as part of Compiler Design coursework.

---

## 🤝 Contributing

Feel free to:
- Report bugs or issues
- Suggest improvements
- Add more compiler design programs
- Enhance documentation

---

## 📧 Support

For questions or issues:
1. Check the compilation steps
2. Verify all tools are properly installed
3. Review error messages carefully
4. Ensure proper file paths and directory structure

---

**Happy Coding! 🚀**
