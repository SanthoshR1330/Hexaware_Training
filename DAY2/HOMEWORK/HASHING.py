learner_ids = [101, 102, 103, 104, 102, 105, 103, 106]

seen = set()
duplicates = set()

for learner_id in learner_ids:

    if learner_id in seen:
        duplicates.add(learner_id)

    else:
        seen.add(learner_id)

print("Duplicate IDs:", duplicates)


learners = {
    101: "Arun",
    102: "Bala",
    103: "Charan",
    104: "David",
    105: "Ezhil",
    106: "Kavin"
}
print("Learner Records:", learners)


search_id = 103

if search_id in learners:
    print("Learner Found:", learners[search_id])

else:
    print("Learner Not Found")


learners[103] = "Kumar"

print("Updated Learner:", learners[103])


learner_list = [
    (101, "Arun"),
    (102, "Bala"),
    (103, "Charan"),
    (104, "David"),
    (105, "Ezhil"),
    (106, "Kavin")
]

target = 103

for learner in learner_list:

    if learner[0] == target:
        print("Found using list:", learner[1])
        break

else:
    print("Learner Not Found")