# Insurance Premium Bands

## Overview

This project calculates an illustrative insurance premium using an applicant's age, weight, height, smoker status and policy term. It calculates BMI, assigns a BMI category and loading percentage, selects a base premium and calculates the final premium.

## Requirements

- Python 3.13 or later
- No third-party packages are required

## Project structure

```text
Insurance_Premium_Bands/
├── main.py
├── driver.py
└── README.md
```

## Setup and execution

Open a terminal in the project directory.

Create a virtual environment:

```powershell
py -3.13 -m venv .venv
```

Activate it in Windows PowerShell:

```powershell
.\.venv\Scripts\Activate.ps1
```

Run the application:

```powershell
python driver.py
```

Deactivate the environment:

```powershell
deactivate
```

## Assumptions used in this exercise

The assignment does not specify exact premium amounts or loading percentages. The following sample values are used for practice and are not actual insurance pricing.

### BMI categories and loading

| BMI | Category | Loading |
|---:|---|---:|
| Below 16 | Underweight | 12% |
| 16 to below 18.5 | Underweight | 5% |
| 18.5 to below 25 | Normal | 0% |
| 25 to below 30 | Overweight | 10% |
| 30 or above | Obese | 20% |

### Smoker loading

- Smoker: 25%
- Non-smoker: 0%

The smoker loading is added to the BMI loading.

### Base premium by age and policy term

| Age band | 10-year term | 20-year term |
|---|---:|---:|
| 18–30 | Rs. 5,000 | Rs. 8,000 |
| 31–45 | Rs. 7,000 | Rs. 10,000 |
| 46–60 | Rs. 9,000 | Rs. 13,000 |

Applicants outside the age range 18–60 or using a policy term other than 10 or 20 years are ineligible.

## Calculation

BMI is calculated as:

```text
BMI = weight in kilograms / (height in metres × height in metres)
```

The final premium is:

```text
Final premium = Base premium × (1 + total loading / 100)
```

Total loading is the BMI loading plus the smoker loading.

## Python concepts demonstrated

- Type hints for variables and function definitions.
- f-strings for formatted output.
- Nested `if` statements for BMI classification.
- `match/case` with guards for age band and policy term.
- Arithmetic, comparison and logical operators.
- `for` loop to process eight applicants.
- `break` when an ineligible applicant is found in batch-validation mode.
- `for-else` when every applicant in the batch is eligible.
- Type conversion using `int()` and handling `ValueError`.

## Type conversion cases

| Input | Conversion | Result |
|---|---|---|
| `"25"` | `int("25")` | 25 |
| `"twenty"` | `int("twenty")` | Raises `ValueError` |
| `""` | `int("")` | Raises `ValueError` |

Python raises `ValueError` when a string cannot be converted to an integer. The program handles these cases using `try-except`.

## Files

- `main.py` contains BMI calculation, classification, premium calculation, batch validation and conversion examples.
- `driver.py` contains eight sample applicants and displays the assessment results.
