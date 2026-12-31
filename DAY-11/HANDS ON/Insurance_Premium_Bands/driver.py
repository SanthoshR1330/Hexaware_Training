from main import (
    demonstrate_type_conversion,
    process_applicants,
    validate_batch,
)


applicants: list[dict] = [
    {"name": "Arun", "age": 25, "weight": 68, "height": 1.72, "smoker": False, "term": 10},
    {"name": "Priya", "age": 29, "weight": 55, "height": 1.60, "smoker": False, "term": 20},
    {"name": "Rahul", "age": 35, "weight": 82, "height": 1.75, "smoker": True, "term": 10},
    {"name": "Divya", "age": 42, "weight": 70, "height": 1.65, "smoker": False, "term": 20},
    {"name": "Kumar", "age": 50, "weight": 90, "height": 1.70, "smoker": True, "term": 10},
    {"name": "Mani", "age": 60, "weight": 64, "height": 1.68, "smoker": False, "term": 20},
    {"name": "Vijay", "age": 65, "weight": 75, "height": 1.70, "smoker": False, "term": 10},
    {"name": "Anu", "age": 27, "weight": 48, "height": 1.65, "smoker": True, "term": 10},
]


def main() -> None:
    results: list[dict] = process_applicants(applicants)

    print(f"{'INSURANCE PREMIUM ASSESSMENT':^78}")
    print(f"{'NAME':<12}{'STATUS':<14}{'BMI':>8}{'BMI CATEGORY':<16}{'FINAL PREMIUM':>18}")
    print("-" * 78)

    for result in results:
        status: str = "Eligible" if result["eligible"] else "Ineligible"
        print(
            f"{result['name']:<12}"
            f"{status:<14}"
            f"{result['bmi']:>8.2f}"
            f"{result['bmi_category']:<16}"
            f"{result['premium']:>18.2f}"
        )

    print("\nBATCH VALIDATION MODE")
    validate_batch(applicants)

    demonstrate_type_conversion()


if __name__ == "__main__":
    main()
