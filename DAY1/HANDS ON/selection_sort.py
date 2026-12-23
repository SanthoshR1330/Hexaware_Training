def selection_sort(num):
    n=len(num)
    for i in range(n):
        min_index=i
        for j in range(i+1,n):
            if num[j]< num[min_index]:
                min_index=j
        num[i],num[min_index]=num[min_index],num[i]
    return num

num=[12,54,23,89,27,8354]
result=selection_sort(num)
print(result)