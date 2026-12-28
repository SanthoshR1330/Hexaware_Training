use("TMS_DB_ONE");

db.learners.insertMany([
  {_id:101, name:"Arun Kumar", email:"arun@example.com", age:21, city:"Coimbatore"},
  {_id:102, name:"Priya S", email:"priya@example.com", age:22, city:"Chennai"},
  {_id:103, name:"Karthik R", email:"karthik@example.com", age:20, city:"Bangalore"},
  {_id:104, name:"Meena V", email:"meena@example.com", age:23, city:"Madurai"},
  {_id:105, name:"Divya P", email:"divya@example.com", age:21, city:"Salem"},
  {_id:106, name:"Rahul M", email:"rahul@example.com", age:24, city:"Coimbatore"},
  {_id:107, name:"Nila K", email:"nila@example.com", age:22, city:"Erode"}
]);

db.courses.insertMany([
  {_id:201, name:"Python Programming", durationDays:30, fee:8500},
  {_id:202, name:"SQL Server", durationDays:25, fee:7500},
  {_id:203, name:"Java Programming", durationDays:35, fee:9000},
  {_id:204, name:"MongoDB", durationDays:20, fee:7000},
  {_id:205, name:"Data Science", durationDays:45, fee:12000}
]);

db.trainers.insertMany([
  {_id:301, name:"Ramesh", email:"ramesh.trainer@example.com"},
  {_id:302, name:"Kavitha", email:"kavitha.trainer@example.com"},
  {_id:303, name:"Suresh", email:"suresh.trainer@example.com"},
  {_id:304, name:"Anitha", email:"anitha.trainer@example.com"}
]);

db.batches.insertMany([
  {_id:401, name:"PY-DEC-A", courseId:201, trainerId:301, startDate:ISODate("2026-12-01"), endDate:ISODate("2026-12-30")},
  {_id:402, name:"SQL-DEC-A", courseId:202, trainerId:302, startDate:ISODate("2026-12-01"), endDate:ISODate("2026-12-25")},
  {_id:403, name:"JAVA-DEC-A", courseId:203, trainerId:303, startDate:ISODate("2026-12-05"), endDate:ISODate("2027-01-08")},
  {_id:404, name:"MONGO-DEC-A", courseId:204, trainerId:304, startDate:ISODate("2026-12-10"), endDate:ISODate("2026-12-29")}
]);

db.enrollments.insertMany([
  {_id:501, learnerId:101, batchId:401, enrollmentDate:ISODate("2026-12-01"), status:"Active"},
  {_id:502, learnerId:102, batchId:401, enrollmentDate:ISODate("2026-12-01"), status:"Active"},
  {_id:503, learnerId:103, batchId:402, enrollmentDate:ISODate("2026-12-02"), status:"Active"},
  {_id:504, learnerId:104, batchId:402, enrollmentDate:ISODate("2026-12-02"), status:"Active"},
  {_id:505, learnerId:105, batchId:403, enrollmentDate:ISODate("2026-12-06"), status:"Active"},
  {_id:506, learnerId:106, batchId:404, enrollmentDate:ISODate("2026-12-11"), status:"Completed"},
  {_id:507, learnerId:101, batchId:402, enrollmentDate:ISODate("2026-12-03"), status:"Active"},
  {_id:508, learnerId:107, batchId:403, enrollmentDate:ISODate("2026-12-07"), status:"Active"}
]);

db.attendance.insertMany([
  {_id:601, enrollmentId:501, date:ISODate("2026-12-15"), status:"Present"},
  {_id:602, enrollmentId:502, date:ISODate("2026-12-15"), status:"Absent"},
  {_id:603, enrollmentId:503, date:ISODate("2026-12-15"), status:"Present"},
  {_id:604, enrollmentId:504, date:ISODate("2026-12-15"), status:"Late"},
  {_id:605, enrollmentId:505, date:ISODate("2026-12-15"), status:"Present"},
  {_id:606, enrollmentId:506, date:ISODate("2026-12-15"), status:"Present"},
  {_id:607, enrollmentId:507, date:ISODate("2026-12-15"), status:"Absent"},
  {_id:608, enrollmentId:508, date:ISODate("2026-12-15"), status:"Present"},
  {_id:609, enrollmentId:501, date:ISODate("2026-12-16"), status:"Present"},
  {_id:610, enrollmentId:502, date:ISODate("2026-12-16"), status:"Present"},
  {_id:611, enrollmentId:503, date:ISODate("2026-12-16"), status:"Absent"},
  {_id:612, enrollmentId:504, date:ISODate("2026-12-16"), status:"Present"}
]);

db.assessment_scores.insertMany([
  {_id:701, enrollmentId:501, assessmentName:"SQL Basics", score:88, date:ISODate("2026-12-18")},
  {_id:702, enrollmentId:502, assessmentName:"SQL Basics", score:76, date:ISODate("2026-12-18")},
  {_id:703, enrollmentId:503, assessmentName:"SQL Basics", score:92, date:ISODate("2026-12-18")},
  {_id:704, enrollmentId:504, assessmentName:"SQL Basics", score:67, date:ISODate("2026-12-18")},
  {_id:705, enrollmentId:505, assessmentName:"Java Basics", score:81, date:ISODate("2026-12-19")},
  {_id:706, enrollmentId:506, assessmentName:"MongoDB Basics", score:95, date:ISODate("2026-12-20")},
  {_id:707, enrollmentId:507, assessmentName:"SQL Basics", score:73, date:ISODate("2026-12-18")},
  {_id:708, enrollmentId:508, assessmentName:"Java Basics", score:84, date:ISODate("2026-12-19")}
]);

db.learner_feedback.insertMany([
  {learnerId:101, course:"SQL Server", rating:5, comment:"Very useful sessions", createdAt:ISODate("2026-12-20")},
  {learnerId:102, course:"SQL Server", rating:4, comment:"Good practical examples", createdAt:ISODate("2026-12-20")},
  {learnerId:103, course:"Python Programming", rating:5, comment:"Clear explanations", createdAt:ISODate("2026-12-21")}
]);

db.activity_log.insertMany([
  {learnerId:101, activity:"Login", activityDate:ISODate("2026-12-20T09:00:00Z")},
  {learnerId:102, activity:"CourseViewed", activityDate:ISODate("2026-12-20T09:15:00Z")},
  {learnerId:103, activity:"AssessmentSubmitted", activityDate:ISODate("2026-12-20T10:00:00Z")}
]);

print("TMS sample data inserted.");
