db = db.getSiblingDB("training_management");

db.enrollments.aggregate([
  { $group: {
      _id: "$trainee_id",
      courses:       { $sum: 1 },
      total_fee:     { $sum: "$fee_paid" },
      average_score: { $avg: "$score" },
      lowest_score:  { $min: "$score" },
      highest_score: { $max: "$score" }
  } },
  { $match: { total_fee: { $gt: 7000 } } },
  { $sort: { total_fee: -1 } }
]);
