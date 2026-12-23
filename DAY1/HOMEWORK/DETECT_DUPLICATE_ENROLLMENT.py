def DETECT_DUPLICATE_ENROLLMENT(enrollments):
    for i in range (len(enrollments)):
        for j in range (i+1,len(enrollments)):
            if enrollments[i]==enrollments[j]:
                print("Duplicate enrollment found for learner id:",enrollments[j][0],"and course:",enrollments[j][1])
        
    return True




enrollments=[(101, "Python"),(103, "Python"),(101, "Python"),(104, "SQL"),(102, "Java"),(105, "Python")]
DETECT_DUPLICATE_ENROLLMENT(enrollments)
