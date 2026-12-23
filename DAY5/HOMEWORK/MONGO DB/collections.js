// Day 5: collections and schema validation (run in mongosh)
db = db.getSiblingDB("TMS_DB");   // same as: use TMS_DB

db.createCollection("course_content");
db.createCollection("learner_feedback");
db.createCollection("activity_log");

db.createCollection("validated_feedback", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["learner_id", "rating", "feedback"],
      properties: {
        learner_id: { bsonType: "int" },
        rating: { bsonType: "int", minimum: 1, maximum: 5 },
        feedback: { bsonType: "string" }
      }
    }
  }
});

// Valid document
db.validated_feedback.insertOne({ learner_id: Int32(101), rating: Int32(5), feedback: "Very useful session" });

// Invalid document: rating 8 (error expected)
try {
  db.validated_feedback.insertOne({ learner_id: Int32(102), rating: Int32(8), feedback: "Good" });
} catch (e) {
  print(e.message);
  printjson(e.errInfo);
}
db.validated_feedback.find();
