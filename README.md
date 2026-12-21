# 3x3 Matrix Calculator in Assembly (MASM)

A menu-driven 3x3 matrix calculator written in x86 assembly language (MASM) using the Irvine32 library. It was built as a semester project for **Computer Organization and Assembly Language (CSP241)**.

## Features

- Enter two 3x3 matrices, A and B
- Addition (A + B)
- Subtraction (A - B)
- Multiplication (A × B)
- Scalar multiplication (number × A)
- Menu repeats until you choose Exit
- Handles an invalid menu choice

## Requirements

- Windows
- Visual Studio with MASM (or any MASM setup)
- [Irvine32 library](http://www.kipirvine.com/asm/) (from *Assembly Language for x86 Processors* by Kip Irvine) installed and configured

## How to Run

1. Clone this repository:
   ```
   git clone https://github.com/<your-username>/<repo-name>.git
   ```
2. Open the project in Visual Studio with the Irvine32 project settings, or add `matrix_calculator.asm` to your existing Irvine32 project.
3. Build and run.

## How to Use

1. Type the 9 numbers of Matrix A, pressing Enter after each one (row by row).
2. Type the 9 numbers of Matrix B in the same way.
3. Choose an option from the menu:

```
1. Addition
2. Subtraction
3. Multiplication
4. Scalar Multiplication
0. Exit
```

4. The result matrix is printed, and the menu appears again.

For scalar multiplication, the number you enter is multiplied with **Matrix A**.

## Example

Input:

```
A = 1 2 3      B = 9 8 7
    4 5 6          6 5 4
    7 8 9          3 2 1
```

| Choice | Result |
| --- | --- |
| 1 (Addition) | +10 +10 +10 / +10 +10 +10 / +10 +10 +10 |
| 2 (Subtraction) | -8 -6 -4 / -2 +0 +2 / +4 +6 +8 |
| 3 (Multiplication) | +30 +24 +18 / +84 +69 +54 / +138 +114 +90 |
| 4 (Scalar, value 3) | +3 +6 +9 / +12 +15 +18 / +21 +24 +27 |

Numbers are printed with `WriteInt`, so positive numbers show a `+` sign.

## How It Works

Each matrix is stored as 9 DWORDs in memory, row by row. The element at `[row][col]` is at byte offset `(row * 3 + col) * 4`.

| Procedure | What it does |
| --- | --- |
| `main` | Prints the menu, reads the choice and calls the right procedure |
| `ReadMatrix` | Reads 9 numbers into a matrix |
| `DisplayMatrix` | Prints a matrix, 3 numbers per line |
| `AddMatrix` | result = A + B |
| `SubMatrix` | result = A - B |
| `MulMatrix` | result = A × B, using three nested loops |
| `ScalarMatrix` | result = number × A |

Matrix addresses are passed to most procedures on the stack.

## Limitations

- Only 3x3 matrices
- Results that do not fit in 32 bits will overflow
- Invalid (non-numeric) input is not checked

## Project Structure

```
.
├── matrix_calculator.asm
└── README.md
```

## Group Members

| Name | Roll No. | Work |
| --- | --- | --- |
| | | Data section, input of matrices, menu (`main`) |
| | | `ReadMatrix`, `DisplayMatrix` |
| | | `AddMatrix`, `SubMatrix` |
| | | `MulMatrix` |
| | | `ScalarMatrix`, test cases |

## Course

Computer Organization and Assembly Language (CSP241), Fall 2026
Institute of Business Management (IoBM), Computer Science Department
