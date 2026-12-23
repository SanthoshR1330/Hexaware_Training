ids = [101, 101, 102, 103, 104, 105]

left = 0
right = 1

while right < len(ids):

    if ids[left] != ids[right]:
        print("Unique:", ids[left])
        left = right

    right = right + 1

print("Unique:", ids[left])