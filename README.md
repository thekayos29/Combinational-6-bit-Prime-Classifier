# 6-Bit Combinational Prime Classifier using $N \bmod d$ Reduction

A pure combinational logic design in Verilog that classifies 6-bit unsigned integers ($N \in [0, 63]$) as prime or composite using the **$N \bmod d$ architecture** and the $\sqrt{N}$ simplification rule.

---

## 📌 Project Overview

This project implements a hardware-efficient 6-bit prime classifier in standard Verilog HDL. The primary goal is to synthesize a gate-level netlist (`main.v`) for hardware implementation using purely combinational logic (no clocks, registers, or sequential state machines).
Yosys 0.37 has been used for synthesizing the netlist.
### Key Features
- **Input:** 6-bit unsigned integer $N = (x_5 x_4 x_3 x_2 x_1 x_0)_2$ where $0 \le N \le 63$.
- **Output:** Single boolean bit `is_prime` (`1` if prime, `0` otherwise).
- **Architecture:** Modulo-based combinational reduction ($N \bmod d$).
- **Synthesis Ready:** Formatted for gate-level synthesis (`main.v`).

---

## 💡 Architectural Principle: $N \bmod d$ & $\sqrt{N}$ Simplification

Instead of using a traditional $6$-variable Karnaugh map (K-map) or testing all numbers from $1$ to $N-1$, the design relies on the **underroot $N$ ($\sqrt{N}$) mathematical simplification rule**:

$$\text{If } N \text{ is composite, it must have a prime factor } d \le \lfloor\sqrt{N}\rfloor$$

For a 6-bit integer, the maximum value is $N_{max} = 63$. Thus:
$$d_{max} = \lfloor\sqrt{63}\rfloor = 7$$

Consequently, primality testing for any 6-bit number only requires checking divisibility against prime divisors **$d \in \{2, 3, 5, 7\}$**.

---

## 📐 Mathematical Formulation

A 6-bit integer $N$ is prime if and only if:
1. $N \in \{2, 3, 5, 7\}$ **OR**
2. $N > 7$ **AND** $(N \bmod 2 \neq 0) \land (N \bmod 3 \neq 0) \land (N \bmod 5 \neq 0) \land (N \bmod 7 \neq 0)$

There are **18 prime numbers** within the 6-bit unsigned range $[0, 63]$:
$$\text{Primes} = \{2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61\}$$

---

## 🛠 Modulo Logic Decomposition

The modulo units are realized using pure combinational sub-graphs:

1. **$N \bmod 2$**:
   - $N \bmod 2 = x_0$. Divisible by 2 if $x_0 = 0$.
2. **$N \bmod 3$**:
   - Uses alternating sum property ($2^k \equiv (-1)^k \pmod 3$):
     $$N \bmod 3 \equiv (x_0 + x_2 + x_4) - (x_1 + x_3 + x_5) \pmod 3$$
3. **$N \bmod 5$**:
   - Uses powers of 2 mod 5 ($1, 2, 4, 3, 1, 2$):
     $$N \bmod 5 \equiv (x_0 + x_4) + 2(x_1 + x_5) + 4x_2 + 3x_3 \pmod 5$$
4. **$N \bmod 7$**:
   - Splitting $N$ into two 3-bit octal digits $N_{hi} = (x_5 x_4 x_3)_2$ and $N_{lo} = (x_2 x_1 x_0)_2$:
     $$N \bmod 7 \equiv (N_{hi} + N_{lo}) \pmod 7$$

---

<img width="940" height="468" alt="image" src="https://github.com/user-attachments/assets/00366e60-0b98-430a-933b-7bdbb1398447" />
