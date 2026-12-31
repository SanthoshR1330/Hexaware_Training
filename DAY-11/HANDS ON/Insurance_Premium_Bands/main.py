from typing import Any


def calculate_bmi(weight: float, height: float) -> float:
    if weight <= 0 or height <= 0:
        raise ValueError("Weight and height must be greater than zero.")

    return weight / (height * height)


def classify_bmi(bmi: float) -> tuple[str, float]:
    # Nested conditions classify BMI and assign the loading percentage.
    if bmi < 18.5:
        category: str = "Underweight"
        if bmi < 16:
            loading: float = 12.0
        else:
            loading = 5.0
    else:
        if bmi < 25:
            category = "Normal"
            loading = 0.0
        else:
            if bmi < 30:
                category = "Overweight"
                loading = 10.0
            else:
                category = "Obese"
                loading = 20.0

    return category, loading


def get_base_premium(age: int, term: int) -> float:
    # Match/case guards select a base premium using age and policy term.
    match (age, term):
        case (a, t) if 18 <= a <= 30 and t == 10:
            return 5000.0
        case (a, t) if 18 <= a <= 30 and t == 20:
            return 8000.0
        case (a, t) if 31 <= a <= 45 and t == 10:
            return 7000.0
        case (a, t) if 31 <= a <= 45 and t == 20:
            return 10000.0
        case (a, t) if 46 <= a <= 60 and t == 10:
            return 9000.0
        case (a, t) if 46 <= a <= 60 and t == 20:
            return 13000.0
        case _:
            return 0.0


def evaluate_applicant(applicant: dict[str, Any]) -> dict[str, Any]:
    name: str = applicant["name"]
    age: int = applicant["age"]
    weight: float = applicant["weight"]
    height: float = applicant["height"]
    smoker: bool = applicant["smoker"]
    term: int = applicant["term"]

    if age < 18 or age > 60 or weight <= 0 or height <= 0 or term not in (10, 20):
        return {
            "name": name,
            "eligible": False,
            "reason": "Invalid age, measurements or policy term",
            "bmi": 0.0,
            "bmi_category": "N/A",
            "premium": 0.0,
        }

    bmi: float = calculate_bmi(weight, height)
    bmi_category: str
    bmi_loading: float
    bmi_category, bmi_loading = classify_bmi(bmi)

    base_premium: float = get_base_premium(age, term)

    # Smoker loading is added to BMI loading.
    smoker_loading: float = 25.0 if smoker else 0.0
    total_loading: float = bmi_loading + smoker_loading

    # Precedence: parentheses first, then multiplication/division,
    # then addition. The loading fraction is applied to the base premium.
    final_premium: float = base_premium * (1 + total_loading / 100)

    # Eligibility uses comparison operators (<, >) and logical operators (or, and).
    eligible: bool = (18 <= age <= 60) and (base_premium > 0) and (bmi > 0)

    if eligible:
        reason: str = "Eligible"
    else:
        reason = "Not eligible"

    return {
        "name": name,
        "eligible": eligible,
        "reason": reason,
        "bmi": bmi,
        "bmi_category": bmi_category,
        "premium": final_premium,
    }


def process_applicants(applicants: list[dict[str, Any]]) -> list[dict[str, Any]]:
    results: list[dict[str, Any]] = []

    for applicant in applicants:
        result: dict[str, Any] = evaluate_applicant(applicant)
        results.append(result)

    return results


def validate_batch(applicants: list[dict[str, Any]]) -> None:
    # Stop at the first ineligible applicant. The loop-else runs only
    # when the loop finishes without encountering break.
    for applicant in applicants:
        result: dict[str, Any] = evaluate_applicant(applicant)

        if not result["eligible"]:
            print(f"Batch validation stopped: {result['name']} is ineligible.")
            break
    else:
        print("Batch validation successful: all applicants are eligible.")


def demonstrate_type_conversion() -> None:
    print("\nTYPE CONVERSION CHECKS")

    age_input: str = "25"
    try:
        age: int = int(age_input)
        print(f"Converted age: {age}")
    except ValueError:
        print(f"Cannot convert '{age_input}' to an integer.")

    invalid_input: str = "twenty"
    try:
        age = int(invalid_input)
        print(f"Converted age: {age}")
    except ValueError:
        print(f"Cannot convert '{invalid_input}' to an integer.")

    empty_input: str = ""
    try:
        age = int(empty_input)
        print(f"Converted age: {age}")
    except ValueError:
        print("Empty input cannot be converted to an integer.")
