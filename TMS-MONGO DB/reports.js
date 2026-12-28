use("TMS_DB_ONE");

// Read all learners
db.learners.find();

// WHERE-style filters
db.learners.find({city:"Coimbatore"});
db.learners.find({age:{$gte:21,$lte:23}});
db.courses.find({fee:{$gt:8000}});

// Projection and sorting
db.learners.find({}, {_id:1, name:1, city:1}).sort({name:1});
db.courses.find({}, {name:1, fee:1, _id:0}).sort({fee:-1});

// Count and distinct
db.learners.countDocuments();
db.learners.distinct("city");

// UPDATE
db.courses.updateOne({_id:202}, {$set:{fee:7800}});
db.learners.updateOne({_id:101}, {$set:{city:"Coimbatore"}});

// DELETE demonstration: delete only if no enrollment exists.
const learnerToDelete = 107;
if (db.enrollments.countDocuments({learnerId:learnerToDelete}) === 0) {
  db.learners.deleteOne({_id:learnerToDelete});
} else {
  print("Delete blocked: learner has enrollment records.");
}

// Verify documents
db.courses.find({_id:202});
db.learners.find();
