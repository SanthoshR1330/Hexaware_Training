db = db.getSiblingDB("training_management");

db.training_records.insertOne({
  _id: 1,
  trainee: { name: "Asha", city: "Chennai" },
  courses: [ { title: "MongoDB", score: 85 }, { title: "SQL", score: 72 } ]
});
db.training_records.findOne({ _id: 1 });
