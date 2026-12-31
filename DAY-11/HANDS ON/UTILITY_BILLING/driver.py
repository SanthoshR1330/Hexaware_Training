from main import (
    calculate_bill,
    interactive_readings,
    print_bill,
    print_monthly_statement,
    get_valid_category,
    get_valid_units,
    get_yes_no,
)


def main() -> None:
    # Sample consumption values for the 12-month statement.
    monthly_consumption: list[float] = [
        85, 100, 101, 150, 200, 201,
        250, 300, 400, 401, 450, 500
    ]

    print(f"{'UTILITY BILLING CALCULATOR':^50}")
    print(f"{'=' * 50}")

    print_monthly_statement(monthly_consumption)

    print(f"\nEnter details to calculate a customer bill.")
    units: float = get_valid_units("Enter units consumed: ")
    category: str = get_valid_category()
    late_payment: bool = get_yes_no("Is this a late payment? (y/n): ")
    online_payment: bool = get_yes_no("Is this an online payment? (y/n): ")

    bill: dict = calculate_bill(
        units=units,
        category=category,
        late_payment=late_payment,
        online_payment=online_payment,
    )

    print_bill(bill)

    interactive_readings()


if __name__ == "__main__":
    main()
