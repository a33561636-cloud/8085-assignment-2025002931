 8085 Microprocessor Assembly Assignment

A collection of Intel 8085 Assembly Language programs developed and verified using GNUSim8085, covering arithmetic operations with carry handling, 1's & 2's complement calculation, and array parity classification (even/odd counting).

---

 Student Information:

| Full Name: Aya yasser selim   |
| Student ID: 2025002931        |
| Section / Group: S5           |

---

 📁 Repository Structure

  text
8085-assignment-2025002931/
├── README.md
├── .gitignore
├── q1_add_carry.asm
├── q2_complement.asm
└── q3_even_odd.asm


---

 Programs Overview & Memory Mapping

 1. q1_add_carry.asm` — 8-Bit Addition with Carry Detection
Adds two 8-bit unsigned numbers stored in consecutive memory locations, stores the 8-bit sum, and records whether an arithmetic carry occurred.
   Inputs:
    2500H : First 8-bit operand
    2501H : Second 8-bit operand
   Outputs:
    2502H : 8-bit Sum result
    2503H : Carry flag status (`01H` if carry occurred, `00H` otherwise)

---

 2. q2_complement.asm  — 1's and 2's Complement Calculator
Reads an 8-bit value from memory and computes both its 1's complement (bitwise inversion) and 2's complement (bitwise inversion + 1).
  Input:
    2500H: Original 8-bit number
  Outputs:
    2501H : 1's Complement result
    2502H : 2's Complement result

---

 3. q3_even_odd.asm — Even & Odd Numbers Counter
Iterates through an array of $N$ bytes in memory, checks the Least Significant Bit (LSB) of each element using  ANI 01H , and counts how many elements are even and how many are odd.
  Inputs:
     2500H : Array length (N, number of elements)
     2501H  to `2501H + N - 1: Array elements
  Outputs:
    2600H : Total count of Even numbers
    2601H : Total count of Odd  numbers

---

  How to Run in GNUSim8085

1. Open GNUSim8085.
2. Load any '.asm' file via **File → Open.
3. Open the 'Memory' tab on the right panel, set the starting address to '2500h', and enter your test inputs in                     Decimal  format.
4. Click   Assemble  (F8) to verify there are zero syntax errors.
5. Click   Execute   (F9) to run the program and inspect the output addresses ( 2502H – 2503H  or  2600H –2601H).

> Note: GNUSim8085's Memory editor expects 'Decimal' values when entering data manually in the table (e.g., enter 139 for 8BH).
