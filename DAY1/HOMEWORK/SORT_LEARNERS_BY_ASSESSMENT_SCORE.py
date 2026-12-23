def SORT_LEARNERS_BY_ASSESSMENT_SCORE(learners):
    
    for i in range (1,len(learners)):
        key=learners[i]
        j=i-1
        while j>=0 and learners[j]["score"]>key["score"]:
            learners[j+1]=learners[j]
            j=j-1
        learners[j+1]=key
    return learners



learners = [
    {"id": 101, "name": "Amit", "score": 75},
    {"id": 102, "name": "Neha", "score": 92},
    {"id": 103, "name": "Raj", "score": 68},
    {"id": 104, "name": "Priya", "score": 85},
    {"id": 105, "name": "Karan", "score": 92}
]
print(SORT_LEARNERS_BY_ASSESSMENT_SCORE(learners))