# UnitLang

**UnitLang** is a domain-specific language (DSL) compiler frontend built with **JFlex** and **Java CUP** for physical quantity calculations, dimensional analysis, and automatic unit conversions.

Developed as a Compiler Construction coursework project at **COMSATS University Islamabad, Abbottabad Campus**.

---

## Features

- **12 Physical Quantity Types:** Enforces dimensional type checking for declarations, assignments, and arithmetic operations (`length`, `mass`, `time`, `temperature`, `area`, `volume`, `speed`, `acceleration`, `force`, `energy`, `pressure`, and `power`).
- **28 Built-in Units:** Automatic factor-based SI conversions and offset-based temperature conversions (`C`, `K`, `F`).
- **Derived Dimensions:** Computes physical dimensions automatically across multiplication and division (e.g., `L * L → L2 (m2)`, `M * L/T2 → N`, `L / T → m/s`).
- **Immutable Constants:** Supports `const` declarations and prevents reassignment.
- **In-Place & Display Conversions:** Converts values for display (`show expr in unit;`) or mutates variables permanently (`convert id to unit;`).
- **Runtime Symbol Table:** Tracks variable names, types, values, units, dimensions, and `const` flags, printing the full table at the end of execution.
- **Rich Expression Grammar:** Supports unary/binary arithmetic, relational comparisons with unit normalization, prefix/postfix `++` and `--`, ternary `?:`, plus syntax rules for `if`/`else`, functions, and `return`.

---

## Tech Stack

- **Java** (JDK)
- **JFlex** — Lexical analyzer generator (`Myclass.jflex`)
- **Java CUP** — LALR(1) parser generator (`parser.cup`)

---

## Project Structure

```text
UnitLang/
├── Myclass.jflex   # JFlex lexical specification (keywords, units, numbers, operators)
├── parser.cup      # Java CUP grammar, precedence rules, and semantic analyzer
├── Main.java       # Driver program reading input source files
├── input.txt       # Sample UnitLang test program
└── README.md
```

*(Running JFlex and Java CUP generates `sym.java`, `parser.java`, and the scanner Java class.)*

---

## Supported Types & Units

| Quantity Type | Dimension | Supported Units |
| :--- | :--- | :--- |
| `length` | `L` | `mm`, `cm`, `m`, `km` |
| `mass` | `M` | `g`, `kg` |
| `time` | `T` | `ms`, `s`, `min`, `h` |
| `temperature` | `TEMP` | `C`, `K`, `F` |
| `area` | `L2` | `cm2`, `m2`, `km2` |
| `volume` | `L3` | `cm3`, `m3`, `km3` |
| `speed` | `L/T` | `m/s`, `km/h` |
| `acceleration` | `L/T2` | `m/s2` |
| `force` | `M*L/T2` | `N`, `kg*m/s2` |
| `energy` | `M*L2/T2` | `J` |
| `pressure` | `M/L*T2` | `Pa` |
| `power` | `M*L2/T3` | `W` |
| *(derived via `M / L3`)* | `M/L3` | `kg/m3` |

### Built-in Dimensional Derivations

| Expression | Resulting Unit | Resulting Dimension |
| :--- | :--- | :--- |
| `L * L` | `m2` | `L2` |
| `L2 * L` / `L * L2` | `m3` | `L3` |
| `M * L/T2` / `L/T2 * M` | `N` | `M*L/T2` |
| `M*L/T2 * L` / `L * M*L/T2` | `J` | `M*L2/T2` |
| `L / T` | `m/s` | `L/T` |
| `L/T / T` | `m/s2` | `L/T2` |
| `M / L3` | `kg/m3` | `M/L3` |
| `M*L/T2 / L2` | `Pa` | `M/L*T2` |
| `M*L2/T2 / T` | `W` | `M*L2/T3` |

---

## Operator Precedence

From lowest to highest precedence as defined in `parser.cup`:

1. Ternary: `? :` (right-associative)
2. Logical OR: `||` (left)
3. Logical AND: `&&` (left)
4. Equality: `==`, `!=` (left)
5. Relational: `>`, `<`, `>=`, `<=` (left)
6. Additive: `+`, `-` (left)
7. Multiplicative: `*`, `/`, `%` (left)
8. Unary: `!`, unary `+` / `-` (right)
9. Exponentiation: `^` (right)

---

## Language Syntax Overview

```text
length d = 5 km;                    // Typed declaration
const g = 9.8 m/s2;                 // Untyped constant
d = 200 m;                          // Reassignment (auto-converts to d's unit)
show d;                             // Print value and current unit
show d in m;                        // Print converted value without mutating d
convert d to m;                     // Convert variable d in place
input mass m1;                      // Register variable with default unit (0.0 kg)
length big = d > 100 m ? d : 100 m; // Ternary & unit-aware comparison
d++;                                // Prefix/postfix increment and decrement
```

Syntax rules are also defined for `if`/`else`, `function` declarations with parameters, `return` statements, function calls, and compound assignments (`+=`, `-=`, `*=`, `/=`, `%=`, `^=`).

---

## Build & Run

Make sure JFlex and Java CUP (runtime + generator JAR) are installed and available on your `PATH` / `CLASSPATH`.

```bash
# 1. Generate the lexer from JFlex
jflex Myclass.jflex

# 2. Generate parser.java and sym.java from Java CUP
java -jar java-cup-11b.jar parser.cup

# 3. Compile all generated and driver Java sources
javac *.java

# 4. Run UnitLang on an input file
java Main input.txt
```

*(If your CUP JAR has a different filename or is not on `CLASSPATH`, pass it via `-cp` during compilation and execution, using `;` on Windows CMD/PowerShell or `:` on Linux/WSL.)*

---

## Sample `input.txt`

*(Comments are omitted so it works even if the scanner does not strip `//`.)*

```text
length d1 = 2 km;
length d2 = 500 m;
length total = d1 + d2;
show total in m;
convert d1 to m;

length w = 5 m;
length h = 2 m;
area room = w * h;

time t = 10 s;
speed v = d2 / t;
mass m = 10 kg;
acceleration a = v / t;
force f = m * a;
energy e = f * d2;
pressure p = f / room;
power pw = e / t;

show v;
show f;
show e;
show p;
show pw;

temperature temp = 25 C;
show temp in F;
show temp in K;
convert temp to K;

const g = 9.8 m/s2;
length bigger = d1 > d2 ? d1 : d2;
show bigger;

show d2++;
input mass m2;
```

### Expected Key Output

```text
RESULT: 2500.0 m
Converted d1: 2000.0 m
RESULT: 50.0 m/s
RESULT: 50.0 N
RESULT: 25000.0 J
RESULT: 5.0 Pa
RESULT: 2500.0 W
RESULT: 77.0 F
RESULT: 298.15 K
Converted temp: 298.15 K
RESULT: 2000.0 m
RESULT: 500.0 m
--- Symbol Table ---
...
```

### Example Semantic Error Checks

| Input | Reported Error |
| :--- | :--- |
| `length x = 5 kg;` | `Semantic Error: Cannot assign M to length 'x'.` |
| `length bad = 2 km + 5 s;` | `Semantic Error: Cannot add L and T` |
| `show 10 km in kg;` | `Semantic Error: km cannot be converted to kg` |
| `const c = 10 m;` followed by `c = 5 m;` | `Semantic Error: Cannot reassign constant 'c'.` |
| `show unknown;` | `Semantic Error: Undeclared variable 'unknown'.` |

---

## Current Limitations

- **Syntax-only control flow & functions:** `if`/`else`, `function`, `return`, and function calls are parsed syntactically without runtime branching, scoping, or call execution; `if`/`else` evaluates actions inside both blocks during bottom-up parsing.
- **Placeholder operators:** `%`, `^`, `&&`, `||`, and `!` currently return an operand unchanged, and compound assignments (`+=`, `-=`, `*=`, `/=`, `%=`, `^=`) are evaluated as plain `=`.
- **Unitless numbers (`SCALAR`):** Multiplication, division, and relational comparisons look up operands in `unitTable`, so bare numbers without units can trigger a `NullPointerException`.
- **Temperature arithmetic:** Offset-based `C`/`K`/`F` conversion applies in `show ... in` and `convert`, not yet in `+`, `-`, assignments, or comparisons.
- **Input stub:** `input <type> <id>;` registers the variable with value `0` and a default unit (`m`, `kg`, `s`, or `""`) rather than reading interactive stdin.
- **Additional planned fixes:** Guarding `++`/`--` against `const` mutation and undeclared identifiers, rejecting duplicate `input` declarations, and adding a `density` type keyword.

---

## Author

- **Asim Nawaz**
- **Arslan Ahmed Khan**
- **Abdul Haseeb**  
BS Computer Science — COMSATS University Islamabad, Abbottabad Campus
