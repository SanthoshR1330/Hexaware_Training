def binary_search(arr,target):
    low=0
    high=len(arr)-1
    while low<=high:
        mid=(low+high)//2
        if arr[mid]==target:
            return mid
        elif arr[mid]<target:
            low=mid+1
        else:
            high=mid-1
    return -1
arr=[101, 105, 109, 112, 115, 120, 125, 130, 135, 140]
print(binary_search(arr, 125))
print(binary_search(arr, 115))
print(binary_search(arr, 200))