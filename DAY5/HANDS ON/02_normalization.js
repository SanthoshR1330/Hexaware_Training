db = db.getSiblingDB("TMS_DB");

db.students.drop();
db.feedback.drop();
db.feedback_embedded.drop();

db.students.insertMany([
  { _id: 101, name: "Asha",  city: "Coimbatore" },
  { _id: 102, name: "Ravi",  city: "Chennai" },
  { _id: 103, name: "Meena", city: "Madurai" }
]);
db.feedback.insertOne({ studentId: 101, course: "DB101", rating: 4 });
db.feedback.insertMany([
  { studentId: 102, course: "DB101", rating: 5 },
  { studentId: 103, course: "PY101", rating: 2 }
]);

db.feedback_embedded.insertOne({
  student: { id: 101, name: "Asha" },
  course: "DB101",
  ratings: [ { topic: "SQL", score: 4 }, { topic: "MongoDB", score: 5 } ]
});
db.feedback.aggregate([
  { $lookup: { from: "students", localField: "studentId",
               foreignField: "_id", as: "student" } }
]);

