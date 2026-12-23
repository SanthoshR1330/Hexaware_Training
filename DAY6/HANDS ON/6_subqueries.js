db = db.getSiblingDB("training_management");

db.enrollments.aggregate([
  { $setWindowFields: { output: { average_fee: { $avg: "$fee_paid" } } } },
  { $match: { $expr: { $gt: ["$fee_paid", "$average_fee"] } } }
]);

db.trainees.find({ _id: { $nin: db.enrollments.distinct("trainee_id") } });
