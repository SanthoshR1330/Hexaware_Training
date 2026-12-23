db = db.getSiblingDB("training_management");

db.trainees.aggregate([
  { $project: {
      upper_name:  { $toUpper: "$name" },
      lower_city:  { $toLower: "$city" },
      name_length: { $strLenCP: "$name" },
      short_name:  { $substrCP: ["$name", 0, 3] },
      label:       { $concat: ["$name", " - ", "$city"] }
  } }
]);

db.enrollments.aggregate([
  { $project: {
      year:        { $year: "$enrolled_on" },
      month:       { $month: "$enrolled_on" },
      joined:      { $dateToString: { format: "%d-%m-%Y", date: "$enrolled_on" } },
      end_date:    { $dateAdd: { startDate: "$enrolled_on", unit: "day", amount: 30 } },
      days_passed: { $dateDiff: { startDate: "$enrolled_on", endDate: "$$NOW", unit: "day" } }
  } }
]);

db.enrollments.aggregate([
  { $project: {
      fee_with_tax: { $round: [{ $multiply: ["$fee_paid", 1.18] }, 2] },
      monthly_ceil: { $ceil: { $divide: ["$fee_paid", 3] } },
      monthly_floor:{ $floor: { $divide: ["$fee_paid", 3] } },
      score_mod:    { $mod: ["$score", 10] }
  } }
]);

db.enrollments.aggregate([
  { $project: { current_time: "$$NOW", id_type: { $type: "$_id" }, size_bytes: { $bsonSize: "$$ROOT" } } }
]);
