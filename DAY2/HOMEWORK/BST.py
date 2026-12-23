class Node:
    def __init__(self, value):
        self.value = value
        self.left = None
        self.right = None


def insert(root, value):

    if root is None:
        return Node(value)

    if value < root.value:
        root.left = insert(root.left, value)

    elif value > root.value:
        root.right = insert(root.right, value)

    return root


def inorder(root):

    if root is not None:
        inorder(root.left)
        print(root.value, end=" ")
        inorder(root.right)


def preorder(root):

    if root is not None:
        print(root.value, end=" ")
        preorder(root.left)
        preorder(root.right)


def postorder(root):
    if root is not None:
        postorder(root.left)
        postorder(root.right)
        print(root.value, end=" ")

def search(root, target):
    if root is None:
        return False
    if root.value == target:
        return True
    if target < root.value:
        return search(root.left, target)
    return search(root.right, target)
values = [50, 30, 70, 20, 40, 60, 80]
root = None
for value in values:
    root = insert(root, value)
print("Inorder Traversal:")
inorder(root)
print("\nPreorder Traversal:")
preorder(root)

print("\nPostorder Traversal:")
postorder(root)

target = 40

if search(root, target):
    print("\n\nValue found")
else:
    print("\n\nValue not found")