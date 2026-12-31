
import os

# 1. Get Current Working Directory
print("\n1. Current Working Directory:")
print(os.getcwd())

# 2. List Files and Folders
print("\n2. Files and Folders:")
print(os.listdir())

# 3. Create a Folder
print("\n3. Create a Folder:")
if not os.path.exists("Python_Practice"):
    os.mkdir("Python_Practice")
    print("Folder created successfully")
else:
    print("Folder already exists")

# 4. Check Whether a File Exists
print("\n4. Check File Exists:")
if os.path.exists("student.py"):
    print("File exists")
else:
    print("File not found")
