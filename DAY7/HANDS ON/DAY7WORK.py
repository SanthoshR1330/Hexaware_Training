def linear_search(learners, target_id):
    for learner in learners:
        if learner["id"] == target_id:
            return learner
    return None
learners = [
{"id": 101, "name": "Amit", "score": 85},
{"id": 102, "name": "Bhavi", "score": 72},
{"id": 103, "name": "Ravi", "score": 90},
{"id": 104, "name": "Neha", "score": 65},
{"id": 105, "name": "Karan", "score": 85}
]
print(linear_search(learners, 103)) 


def descending_order(learners):
    n = len(learners)

    for i in range(n):
        for j in range(0, n-i-1):
            if learners[j]["score"] < learners[j+1]["score"]:
                learners[j], learners[j+1] = learners[j+1], learners[j]

    return learners


learners = [
    {"id": 101, "name": "Amit", "score": 85},
    {"id": 102, "name": "Bhavi", "score": 72},
    {"id": 103, "name": "Ravi", "score": 90},
    {"id": 104, "name": "Neha", "score": 65},
    {"id": 105, "name": "Karan", "score": 85}
]

print(descending_order(learners))


scores = [learner["score"] for learner in learners]

seen = set()
duplicates = set()

for score in scores:
    if score in seen:
        duplicates.add(score)
    else:
        seen.add(score)

print("\nDuplicate Scores:", duplicates)


average = sum(scores) / len(scores)
print("\nAverage Score:", average)
