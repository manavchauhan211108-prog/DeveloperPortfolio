# System Profile & Binary Number Representation

**Student:** Manav  
**Roll Number:** 2601730375  
**Program:** B.Tech CSE (AI & ML), K.R. Mangalam University

---

## Workstation Hardware & OS Specifications

> **Note:** Populate the right column below with the exact outputs observed on your Linux terminal using `lscpu`, `free -h`, `lsblk`, and `uname -a`.

| Component | Specification |
| :--- | :--- |
| CPU Model Name & Cores | _[Run `lscpu` in Linux terminal and record Model name & CPU(s)]_ |
| Total RAM & Available RAM | _[Run `free -h` in Linux terminal and record Total & Available RAM]_ |
| Primary Storage Size & Type | _[Run `lsblk -d -o NAME,SIZE,ROTA` (`ROTA=0` is SSD, `ROTA=1` is HDD)]_ |
| Operating System & Kernel Version | _[Run `uname -a` / `cat /etc/os-release` and record OS & kernel]_ |

---

## Binary Number Representation

### 1. Decimal to Binary Conversion: `75`

Divide `75` repeatedly by `2` and record each quotient and remainder:

- `75 ÷ 2 = 37` remainder **1** (LSB)
- `37 ÷ 2 = 18` remainder **1**
- `18 ÷ 2 = 9` remainder **0**
- `9 ÷ 2 = 4` remainder **1**
- `4 ÷ 2 = 2` remainder **0**
- `2 ÷ 2 = 1` remainder **0**
- `1 ÷ 2 = 0` remainder **1** (MSB)

Reading the remainders from bottom to top (MSB to LSB):

**`75₁₀ = 1001011₂`**

*(Verification: `64 + 8 + 2 + 1 = 75`)*

---

### 2. Binary to Decimal Conversion: `110101`

Using the positional weight method (powers of `2` from right to left starting at `2⁰`):

| Bit Position | 5 | 4 | 3 | 2 | 1 | 0 |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Binary Digit** | `1` | `1` | `0` | `1` | `0` | `1` |
| **Positional Weight** | $2^5 = 32$ | $2^4 = 16$ | $2^3 = 8$ | $2^2 = 4$ | $2^1 = 2$ | $2^0 = 1$ |
| **Contribution** | $1 \times 32 = 32$ | $1 \times 16 = 16$ | $0 \times 8 = 0$ | $1 \times 4 = 4$ | $0 \times 2 = 0$ | $1 \times 1 = 1$ |

Sum of all contributions:

`32 + 16 + 0 + 4 + 0 + 1 = 53`

**`110101₂ = 53₁₀`**

---

### 3. Why Computers Use Binary Internally

Computers use binary internally because digital hardware is built from billions of microscopic transistors that reliably represent two stable voltage states—**ON (`1`)** and **OFF (`0`)**—providing high noise immunity and simple logic-gate design.
