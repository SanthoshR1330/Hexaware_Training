class Student:
    """Representing a student in a training program"""

    def __init__(self, name, age):
        self.name = name
        self.age = age

    def display(self):
        """Display student information"""
        print("Name:", self.name)
        print("Age:", self.age)


s1 = Student("Alfred", 22)
s2 = Student("Sam", 23)

s1.display()
s2.display()