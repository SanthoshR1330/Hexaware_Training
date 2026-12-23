db = db.getSiblingDB("training_management");
db.dropDatabase();

db.createCollection("trainees", {
  validator: { $jsonSchema: {
    bsonType: "object",
    required: ["_id", "name", "city", "email"],
    properties: {
      name:  { bsonType: "string" },
      city:  { bsonType: "string" },
      email: { bsonType: "string", pattern: "^.+@.+$" }
    }
  } }
});
db.trainees.createIndex({ email: 1 }, { unique: true });
