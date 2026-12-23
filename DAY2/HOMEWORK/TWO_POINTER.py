
def two_sum(scores, target):

    left = 0
    right = len(scores) - 1

    while left < right:

        total = scores[left] + scores[right]

        if total == target:
            return left, right

        elif total < target:
            left = left + 1

        else:
            right = right - 1

    return None
scores = [10, 20, 30, 40, 50, 60, 70]

target = 90

result = two_sum(scores, target)

if result is not None:

    left, right = result

    print("Scores:", scores[left], scores[right])

    print("Positions:", left, right)

else:
    print("Pair Not Found")
