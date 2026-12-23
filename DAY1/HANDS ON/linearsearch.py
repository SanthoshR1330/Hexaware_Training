def linear_search(arr, target):
    for i in range(len(arr)):
        if arr[i]== target:
            return i
        
    return -1
num=[12,23,43,54,67]
target=54
result=linear_search(num,target)
if(result != -1):
    print("Element found at index:",result)
else:
    print("Element not found in the array")
        
