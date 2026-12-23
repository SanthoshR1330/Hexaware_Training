
from collections import deque

courses = [
    "Python Basics",
    "Advanced Python",
    "Machine Learning",
    "SQL Basics",
    "Data Analytics"
]

graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "Machine Learning": [],
    "SQL Basics": ["Data Analytics"],
    "Data Analytics": []
}


# 1. Adjacency List

print("Adjacency List:")

for course in graph:
    print(course, ":", graph[course])


# 2. Adjacency Matrix

matrix = [
    [0, 1, 0, 0, 0],
    [0, 0, 1, 0, 0],
    [0, 0, 0, 0, 0],
    [0, 0, 0, 0, 1],
    [0, 0, 0, 0, 0]
]

print("\nAdjacency Matrix:")

for row in matrix:
    print(row)


# 3. BFS Traversal

def bfs(graph, start):

    visited = set()
    queue = deque([start])

    while queue:

        node = queue.popleft()

        if node not in visited:

            print(node, end=" ")
            visited.add(node)

            for neighbor in graph[node]:

                if neighbor not in visited:
                    queue.append(neighbor)


# 4. DFS Traversal

def dfs(graph, start, visited=None):

    if visited is None:
        visited = set()

    if start not in visited:

        print(start, end=" ")
        visited.add(start)

        for neighbor in graph[start]:
            dfs(graph, neighbor, visited)


# 5. Find Path using BFS

def find_path(graph, start, target):

    queue = deque([[start]])
    visited = set()

    while queue:

        path = queue.popleft()
        node = path[-1]

        if node == target:
            return path

        if node not in visited:

            visited.add(node)

            for neighbor in graph[node]:

                if neighbor not in visited:

                    new_path = path + [neighbor]
                    queue.append(new_path)

    return None
print("\n\nBFS Traversal:")
bfs(graph, "Python Basics")

print("\n\nDFS Traversal:")
dfs(graph, "Python Basics")

print("\n\nPath from Python Basics to Machine Learning:")

path = find_path(graph, "Python Basics", "Machine Learning")

print(path)
