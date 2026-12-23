def bubble_sort(num):
    n=len(num)
    for i in range(n):
        for j in range(n-i-1):
            if num[j]>num[j+1]:
                num[j],num[j+1]=num[j+1],num[j]
    return num

num=[12,43,22,674,1,45]
result=bubble_sort(num)
print(result)