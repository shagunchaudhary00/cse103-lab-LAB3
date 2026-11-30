# Workstation System Profile

| Component | Specification |
| :--- | :--- |
| **CPU Model Name & Cores** | 11th Gen Intel(R) Core(TM) i5-1145G7 @ 2.60GHz (8 cores) |
| **Total RAM & Available RAM** | 15.73 GB Total / 7.31 GB Available |
| **Primary Storage Size & Type** | 97G SSD |
| **Operating System & Kernel** | MINGW64_NT-10.0-26300 3.6.10-5a1665c8.x86_64 x86_64 |

## Binary Number Representation

### 1. Decimal `75` to Binary (Division-by-2 Method)
* $75 \div 2 = 37$ remainder **1**
* $37 \div 2 = 18$ remainder **1**
* $18 \div 2 = 9$ remainder **0**
* $9 \div 2 = 4$ remainder **1**
* $4 \div 2 = 2$ remainder **0**
* $2 \div 2 = 1$ remainder **0**
* $1 \div 2 = 0$ remainder **1**

Reading the remainders from bottom to top, **$75_{10} = 1001011_2$**.

### 2. Binary `1101101` to Decimal (Positional Weight Method)
$$1101101_2 = (1 \times 2^6) + (1 \times 2^5) + (0 \times 2^4) + (1 \times 2^3) + (1 \times 2^2) + (0 \times 2^1) + (1 \times 2^0) = 64 + 32 + 0 + 8 + 4 + 0 + 1 = 109_{10}$$

### 3. Why Computers Use Binary Internally
Computers use binary internally because digital hardware relies on microscopic transistors that cleanly represent two reliable voltage states—ON (`1`) and OFF (`0`)—minimizing signal interference and errors.
