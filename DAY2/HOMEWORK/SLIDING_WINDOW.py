def sliding_window(attendance):
    k = 3

    if len(attendance) < k:
        print("Not enough attendance records")
        return

    current_sum = sum(attendance[:k])

    max_sum = current_sum

    print("Average Attendance:")

    print(round(current_sum / k, 2))

    for i in range(k, len(attendance)):

        current_sum = current_sum - attendance[i-k]

        current_sum = current_sum + attendance[i]

        average = current_sum / k

        print(round(average, 2))

        if current_sum > max_sum:
            max_sum = current_sum

    print("Maximum Total Attendance:", max_sum)

    print("Maximum Average Attendance:", round(max_sum / k, 2))


attendance = [80, 90, 70, 85, 95, 75, 100]

sliding_window(attendance)
