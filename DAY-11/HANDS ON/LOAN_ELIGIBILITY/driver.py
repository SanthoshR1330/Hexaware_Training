
from main import process_applicants

applicants: list[dict] = [
    {"name": "Arun", "age": 25, "income": 50000, "emi": 15000, "score": 780, "employment": "Salaried", "existing_loans": 1},

    {"name": "Priya", "age": 30, "income": 60000, "emi": 20000, "score": 720, "employment": "Salaried", "existing_loans": 0},

    {"name": "Rahul", "age": 19, "income": 40000, "emi": 10000, "score": 760, "employment": "Salaried", "existing_loans": 0},

    {"name": "Divya", "age": 35, "income": 70000, "emi": 20000, "score": 680, "employment": "Self-employed", "existing_loans": 1},

    {"name": "Kumar", "age": 45, "income": 30000, "emi": 20000, "score": 740, "employment": "Salaried", "existing_loans": 1},

    {"name": "Mani", "age": 28, "income": 50000, "emi": 15000, "score": 800, "employment": "Salaried", "existing_loans": 3},

    {"name": "Vijay", "age": 40, "income": 80000, "emi": 25000, "score": 790, "employment": "Self-employed", "existing_loans": 1},

    {"name": "Ravi", "age": -5, "income": 50000, "emi": 10000, "score": 750, "employment": "Salaried", "existing_loans": 0},

    {"name": "Suresh", "age": 32, "income": 0, "emi": 10000, "score": 720, "employment": "Salaried", "existing_loans": 0},

    {"name": "Anu", "age": 29, "income": 45000, "emi": 15000, "score": 900, "employment": "Salaried", "existing_loans": 0}
]

results: list[dict] = process_applicants(applicants)

print(f"\n{'NAME':<12} {'DECISION':<18} {'RATE':<10} {'PRODUCT'}")
print("-" * 60)

for result in results:
    print(f"{result['name']:<12} {result['decision']:<18} {result['rate']:<10.2f} {result['product']}")
