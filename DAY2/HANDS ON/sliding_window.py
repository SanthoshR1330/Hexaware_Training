numbers = [2, 1, 5, 1, 3, 2]
k = 3

window_sum = sum(numbers[:k])
max_sum = window_sum

for i in range(k, len(numbers)):
    window_sum += numbers[i]
    window_sum -= numbers[i-k]

    max_sum = max(max_sum, window_sum)

print("Maximum Sum:", max_sum)