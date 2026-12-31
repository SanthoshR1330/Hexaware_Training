# Utility Billing Calculator

## Overview

The Utility Billing Calculator calculates electricity charges using a progressive four-slab tariff. It applies a consumer-category fixed charge, a late-payment surcharge and an online-payment rebate.

The project demonstrates Python control statements, `match/case`, loops, operators, type hints, input validation and formatted output.

## Requirements

- Python 3.13 or later
- No third-party packages are required

## Project structure

```text
Utility_Billing_Calculator/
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

To deactivate the environment:

```powershell
deactivate
```

## Tariff assumptions

The assignment does not provide numeric rates, so the following illustrative rates are used. They can be changed at the top of `main.py`.

### Progressive energy slabs

| Consumption slab | Rate per unit |
|---|---:|
| 0–100 units | Rs. 1.50 |
| 101–200 units | Rs. 2.50 |
| 201–400 units | Rs. 4.00 |
| Above 400 units | Rs. 6.00 |

The slab calculation is progressive. For example, at 250 units, the first 100 units use the first rate, the next 100 use the second rate, and the remaining 50 use the third rate.

### Consumer fixed charges

| Category | Fixed charge |
|---|---:|
| Domestic | Rs. 50.00 |
| Commercial | Rs. 150.00 |
| Industrial | Rs. 500.00 |

### Additional adjustments

- Late-payment surcharge: 5% of the energy charge plus fixed charge.
- Online-payment rebate: 2% of the subtotal including any late surcharge.
- The rebate is subtracted from the amount payable.

These rates and percentages are sample values for this exercise, not an official electricity tariff.

## Calculation order

1. Calculate the progressive energy charge.
2. Add the fixed charge based on consumer category.
3. If payment is late, add a 5% surcharge.
4. If payment is online, subtract a 2% rebate from the subtotal including surcharge.

The calculation uses parentheses to make operator precedence explicit:

```python
rebate = (subtotal + surcharge) * ONLINE_REBATE_RATE
total = subtotal + surcharge - rebate
```

## Program features

- Four progressive consumption slabs using `if-elif-else`.
- Consumer category mapping using `match/case`.
- Late-payment surcharge and online-payment rebate.
- A `for` loop to print a 12-month consumption statement.
- A `while` loop to accept readings until the user enters `q`.
- Input validation for non-numeric and negative readings.
- f-strings with alignment and two-decimal formatting.

## Boundary test values

| Units | Expected slab |
|---:|---|
| 100 | First slab |
| 101 | Second slab |
| 200 | Second slab |
| 201 | Third slab |
| 400 | Third slab |
| 401 | Fourth slab |

## Sample calculation

For 250 units under the domestic category:

- First 100 units: 100 × 1.50 = Rs. 150.00
- Next 100 units: 100 × 2.50 = Rs. 250.00
- Remaining 50 units: 50 × 4.00 = Rs. 200.00
- Energy charge: Rs. 600.00
- Domestic fixed charge: Rs. 50.00
- Subtotal: Rs. 650.00

If the payment is late and made online:

- Late surcharge: 5% × 650 = Rs. 32.50
- Rebate: 2% × (650 + 32.50) = Rs. 13.65
- Amount payable: Rs. 668.85

## Files

- `main.py` contains billing calculations, validation and statement functions.
- `driver.py` runs the application and collects customer inputs.
