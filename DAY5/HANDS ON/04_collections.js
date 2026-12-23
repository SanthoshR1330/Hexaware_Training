db = db.getSiblingDB("TMS_DB");

db.students.drop();
db.feedback.drop();
db.activity_log.drop();
db.course_feedback.drop();

db.createCollection("students");
db.createCollection("feedback", {
  validator: { $jsonSchema: {
    required: ["studentId", "course", "rating"],
    properties: {
      studentId: { bsonType: "int" },
      course:    { bsonType: "string" },
      rating:    { bsonType: "int", minimum: 1, maximum: 5 }
    }
  } }
});
db.createCollection("activity_log", { capped: true, size: 1048576, max: 1000 });
db.getCollectionNames();
db.feedback.createIndex({ studentId: 1, course: 1 }, { unique: true });

db.runCommand({ collMod: "feedback", validationAction: "warn" });
db.feedback.renameCollection("course_feedback");
db.course_feedback.drop();
