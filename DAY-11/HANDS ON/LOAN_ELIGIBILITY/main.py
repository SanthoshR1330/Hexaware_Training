
def check_loan(applicant: dict) -> dict:
    name: str = applicant["name"]
    age: int = applicant["age"]
    income: float = applicant["income"]
    emi: float = applicant["emi"]
    score: int = applicant["score"]
    employment: str = applicant["employment"]
    existing_loans: int = applicant["existing_loans"]

    valid: bool = True

    # Validate input values
    if age < 0 or income <= 0 or emi <= 0 or score < 300 or score > 850 or existing_loans < 0:
        return {"name": name, "decision": "Invalid Record", "rate": 0.0, "product": "None"}

    # Rule 1: Age eligibility
    if age < 21 or age > 60:
        valid = False

    # Rule 2: Income-to-EMI ratio
    ratio: float = income / emi

    if ratio < 2:
        valid = False

    # Rule 3: Credit score band
    if score >= 750:
        credit_band: str = "Excellent"
    elif score >= 700:
        credit_band = "Good"
    elif score >= 650:
        credit_band = "Average"
    else:
        credit_band = "Poor"
        valid = False

    # Rule 4: Employment type
    if employment == "Salaried":
        employment_valid: bool = True
    elif employment == "Self-employed":
        employment_valid = True
    else:
        employment_valid = False

    if not employment_valid:
        valid = False

    # Rule 5: Existing loan limit
    if existing_loans > 2:
        valid = False

    # Map credit band to interest rate and loan product
    match credit_band:
        case "Excellent":
            rate: float = 8.0
            product: str = "Premium Loan"
        case "Good":
            rate = 10.0
            product = "Standard Loan"
        case "Average":
            rate = 12.0
            product = "Basic Loan"
        case _:
            rate = 0.0
            product = "None"

    # Rule 6: Final decision
    if valid:
        decision: str = "Approved"
    else:
        decision = "Rejected"

    return {
        "name": name,
        "decision": decision,
        "rate": rate,
        "product": product
    }


def process_applicants(applicants: list[dict]) -> list[dict]:
    results: list[dict] = []
    approvals: int = 0
    approval_limit: int = 3

    for applicant in applicants:
        result: dict = check_loan(applicant)

        if result["decision"] == "Invalid Record":
            print(f"Skipping invalid record: {result['name']}")
            continue

        results.append(result)

        if result["decision"] == "Approved":
            approvals += 1

        if approvals >= approval_limit:
            print(f"Daily approval limit reached: {approval_limit}")
            break

    else:
        print("All applicants processed successfully.")

    return results
