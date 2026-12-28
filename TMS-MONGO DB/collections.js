// Run in mongosh. WARNING: drops and recreates these project collections.
use("TMS_DB_ONE");

const collectionNames = [
  "learners", "courses", "trainers", "batches",
  "enrollments", "attendance", "assessment_scores",
  "learner_feedback", "activity_log"
];

collectionNames.forEach(name => {
  if (db.getCollectionNames().includes(name)) {
    db.getCollection(name).drop();
  }
  db.createCollection(name);
});

print("TMS_DB_ONE collections created:");
printjson(db.getCollectionNames());
