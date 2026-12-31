from typing import Any


# Illustrative training rates; replace with the tariff supplied by the trainer.
SLAB_1_RATE: float = 1.50
SLAB_2_RATE: float = 2.50
SLAB_3_RATE: float = 4.00
SLAB_4_RATE: float = 6.00

FIXED_CHARGES: dict[str, float] = {
    "domestic": 50.00,
    "commercial": 150.00,
    "industrial": 500.00,
}

LATE_SURCHARGE_RATE: float = 0.05
ONLINE_REBATE_RATE: float = 0.02


def calculate_energy_charge(units: float) -> float:
    """Calculate progressive slab charges for the consumed units."""
    if units < 0:
        raise ValueError("Consumption cannot be negative.")

    if units <= 100:
        charge: float = units * SLAB_1_RATE
    elif units <= 200:
        charge = (100 * SLAB_1_RATE) + ((units - 100) * SLAB_2_RATE)
    elif units <= 400:
        charge = (100 * SLAB_1_RATE) + (100 * SLAB_2_RATE) + ((units - 200) * SLAB_3_RATE)
    else:
        charge = (
            (100 * SLAB_1_RATE)
            + (100 * SLAB_2_RATE)
            + (200 * SLAB_3_RATE)
            + ((units - 400) * SLAB_4_RATE)
        )

    return charge


def get_fixed_charge(category: str) -> float:
    """Return the fixed charge for the selected consumer category."""
    match category.lower():
        case "domestic":
            return FIXED_CHARGES["domestic"]
        case "commercial":
            return FIXED_CHARGES["commercial"]
        case "industrial":
            return FIXED_CHARGES["industrial"]
        case _:
            raise ValueError("Category must be domestic, commercial or industrial.")


def calculate_bill(
    units: float,
    category: str,
    late_payment: bool = False,
    online_payment: bool = False,
) -> dict[str, Any]:
    """Calculate the complete electricity bill."""
    if units < 0:
        raise ValueError("Consumption cannot be negative.")

    energy_charge: float = calculate_energy_charge(units)
    fixed_charge: float = get_fixed_charge(category)
    subtotal: float = energy_charge + fixed_charge

    # The surcharge is calculated before the online rebate.
    surcharge: float = subtotal * LATE_SURCHARGE_RATE if late_payment else 0.0

    # Parentheses make the intended order explicit:
    # rebate is calculated on the subtotal plus any late surcharge.
    rebate: float = (subtotal + surcharge) * ONLINE_REBATE_RATE if online_payment else 0.0

    total: float = subtotal + surcharge - rebate

    return {
        "units": units,
        "category": category.title(),
        "energy_charge": energy_charge,
        "fixed_charge": fixed_charge,
        "surcharge": surcharge,
        "rebate": rebate,
        "total": total,
    }


def print_bill(bill: dict[str, Any]) -> None:
    """Print a formatted electricity bill."""
    print(f"\n{'ELECTRICITY BILL':^42}")
    print(f"{'-' * 42}")
    print(f"{'Consumer category':<25}: {bill['category']}")
    print(f"{'Consumption (units)':<25}: {bill['units']:.2f}")
    print(f"{'Energy charge':<25}: Rs. {bill['energy_charge']:>10.2f}")
    print(f"{'Fixed charge':<25}: Rs. {bill['fixed_charge']:>10.2f}")
    print(f"{'Late surcharge':<25}: Rs. {bill['surcharge']:>10.2f}")
    print(f"{'Online rebate':<25}: Rs. {bill['rebate']:>10.2f}")
    print(f"{'-' * 42}")
    print(f"{'Amount payable':<25}: Rs. {bill['total']:>10.2f}")


def print_monthly_statement(consumptions: list[float]) -> None:
    """Print a 12-month consumption statement."""
    print(f"\n{'12-MONTH CONSUMPTION STATEMENT':^42}")
    print(f"{'-' * 42}")
    print(f"{'MONTH':<15}{'UNITS':>12}{'ENERGY CHARGE':>15}")
    print(f"{'-' * 42}")

    for month_number, units in enumerate(consumptions, start=1):
        energy_charge: float = calculate_energy_charge(units)
        print(f"{('Month ' + str(month_number)):<15}{units:>12.2f}{energy_charge:>15.2f}")

    print(f"{'-' * 42}")


def interactive_readings() -> None:
    """Accept readings until the user enters q."""
    print(f"\nEnter monthly consumption readings. Type 'q' to finish.")

    while True:
        reading: str = input("Enter units (or q to quit): ").strip()

        if reading.lower() == "q":
            print(f"Reading entry finished.")
            break

        try:
            units: float = float(reading)
            if units < 0:
                print(f"Invalid reading: units cannot be negative.")
                continue

            print(f"Energy charge for {units:.2f} units: Rs. {calculate_energy_charge(units):.2f}")
        except ValueError:
            print(f"Invalid reading. Enter a non-negative number or 'q'.")


def get_yes_no(prompt: str) -> bool:
    """Read a yes/no answer."""
    while True:
        answer: str = input(prompt).strip().lower()
        if answer in ("y", "yes"):
            return True
        if answer in ("n", "no"):
            return False
        print(f"Please enter y or n.")


def get_valid_units(prompt: str) -> float:
    """Read a valid non-negative consumption value."""
    while True:
        try:
            units: float = float(input(prompt).strip())
            if units < 0:
                print(f"Consumption cannot be negative. Try again.")
                continue
            return units
        except ValueError:
            print(f"Invalid input. Please enter a numeric reading.")


def get_valid_category() -> str:
    """Read a supported consumer category."""
    while True:
        category: str = input("Consumer category (domestic/commercial/industrial): ").strip().lower()
        if category in FIXED_CHARGES:
            return category
        print(f"Invalid category. Choose domestic, commercial or industrial.")
