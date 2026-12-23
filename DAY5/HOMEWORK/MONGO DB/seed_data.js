// Day 5: sample documents and CRUD (paste into mongosh one block at a time)
db = db.getSiblingDB("TMS_DB");

// insertOne
db.course_content.insertOne({ course: "Python", module: "Basics", duration_hours: 6, level: "Beginner" });

// insertMany
db.course_content.insertMany([
  { course: "Java", module: "OOP", duration_hours: 8, level: "Intermediate" },
  { course: "SQL Server", module: "Joins", duration_hours: 4, level: "Beginner" }
]);
db.learner_feedback.insertMany([
  { learner_id: 101, course: "Python", rating: 5, comment: "Clear examples" },
  { learner_id: 102, course: "Python", rating: 4, comment: "Good pace" },
  { learner_id: 103, course: "Java", rating: 3, comment: "Need more practice" }
]);
db.activity_log.insertMany([
  { learner_id: 101, action: "login", time: new Date("2026-12-18T09:00:00Z") },
  { learner_id: 102, action: "view_content", time: new Date("2026-12-18T09:15:00Z") },
  { learner_id: 103, action: "login", time: new Date("2026-12-18T09:30:00Z") },
  { learner_id: 104, action: "logout", time: new Date("2026-12-18T10:00:00Z") }
]);

// Read
db.course_content.find();
db.learner_feedback.find();
db.activity_log.find();
db.learner_feedback.findOne({ learner_id: 101 });
db.learner_feedback.find({ rating: { $gt: 3 } });
db.course_content.find({ duration_hours: { $lt: 8 } });
db.activity_log.find({ action: { $eq: "login" } });

// Update
db.learner_feedback.updateOne({ learner_id: 103 }, { $set: { rating: 4 } });
db.course_content.updateMany({ level: "Beginner" }, { $set: { certificate: true } });

// Delete
db.activity_log.deleteOne({ action: "logout" });
db.activity_log.deleteMany({ action: "login" });
db.activity_log.find();
