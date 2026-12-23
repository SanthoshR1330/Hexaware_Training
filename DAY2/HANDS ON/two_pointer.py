scores = [10, 20, 30, 40, 50, 60]
target = 70
left =0
right =len(scores)-1
while left < right:
    if scores[left]+scores[right]==target:
        print(scores[left],scores[right])
        break
    elif scores[left]+scores[right]<target:
        left=left+1
    else:
        right=right-1
else:
    print("No pair found")