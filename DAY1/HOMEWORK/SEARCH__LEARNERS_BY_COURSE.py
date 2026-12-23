def search_learners_by_course(learners, course):
    result=[]
    for i in  learners:
        if i["course"]==course:
            result.append(i)
    return result   

learners = [
    {"id": 101, "name": "Amit", "course": "Python"},
    {"id": 102, "name": "Neha", "course": "Java"},
    {"id": 103, "name": "Raj", "course": "Python"},
    {"id": 104, "name": "Priya", "course": "SQL"},
    {"id": 105, "name": "Karan", "course": "Python"}
]
result=search_learners_by_course(learners, "Python")
print(result)

