db = db.getSiblingDB("training_management");

db.trainers.insertMany([
  { _id: "T1", name: "Suresh", skill: "Database" },
  { _id: "T2", name: "Priya",  skill: "Programming" }
]);

db.courses.insertMany([
  { _id: "C1", title: "MongoDB", trainer_id: "T1", fee: 8000 },
  { _id: "C2", title: "SQL",     trainer_id: "T1", fee: 5000 },
  { _id: "C3", title: "Java",    trainer_id: "T2", fee: 6000 }
]);

db.trainees.insertMany([
  { _id: 1, name: "Asha",  city: "Chennai",    email: "asha@example.com" },
  { _id: 2, name: "Ravi",  city: "Coimbatore", email: "ravi@example.com" },
  { _id: 3, name: "Meena", city: "Madurai",    email: "meena@example.com" }
]);

db.enrollments.insertMany([
  { _id: 101, trainee_id: 1,  course_id: "C1", fee_paid: 8000, score: 85, enrolled_on: ISODate("2026-10-05") },
  { _id: 102, trainee_id: 1,  course_id: "C2", fee_paid: 5000, score: 72, enrolled_on: ISODate("2026-11-12") },
  { _id: 103, trainee_id: 2,  course_id: "C1", fee_paid: 8000, score: 91, enrolled_on: ISODate("2026-11-20") },
  { _id: 104, trainee_id: 99, course_id: "C3", fee_paid: 6000, score: 64, enrolled_on: ISODate("2026-12-01") }
]);

db.trainees.updateOne({ _id: 3 }, { $set: { city: "Salem" } });
db.enrollments.insertOne({ _id: 105, trainee_id: 2, course_id: "C2", fee_paid: 0, score: 0, enrolled_on: new Date() });
db.enrollments.deleteOne({ _id: 105 });
