db = db.getSiblingDB("training_management");

db.trainees.aggregate([
  { $lookup: { from: "enrollments", localField: "_id", foreignField: "trainee_id", as: "e" } },
  { $unwind: "$e" },
  { $project: { _id: 0, name: 1, course_id: "$e.course_id", score: "$e.score" } }
]);

db.trainees.aggregate([
  { $lookup: { from: "enrollments", localField: "_id", foreignField: "trainee_id", as: "e" } },
  { $unwind: { path: "$e", preserveNullAndEmptyArrays: true } },
  { $project: { _id: 0, name: 1, course_id: "$e.course_id" } }
]);

db.enrollments.aggregate([
  { $lookup: { from: "trainees", localField: "trainee_id", foreignField: "_id", as: "t" } },
  { $unwind: { path: "$t", preserveNullAndEmptyArrays: true } },
  { $project: { course_id: 1, name: "$t.name" } }
]);

db.trainees.aggregate([
  { $lookup: { from: "enrollments", localField: "_id", foreignField: "trainee_id", as: "e" } },
  { $unwind: { path: "$e", preserveNullAndEmptyArrays: true } },
  { $project: { _id: 0, name: 1, enrollment_id: "$e._id" } },
  { $unionWith: { coll: "enrollments", pipeline: [
      { $lookup: { from: "trainees", localField: "trainee_id", foreignField: "_id", as: "t" } },
      { $match: { t: { $size: 0 } } },
      { $project: { _id: 0, enrollment_id: "$_id" } }
  ] } }
]);

db.trainees.aggregate([
  { $lookup: { from: "courses", pipeline: [], as: "c" } },
  { $unwind: "$c" },
  { $project: { _id: 0, name: 1, course: "$c.title" } }
]);

db.enrollments.aggregate([
  { $lookup: { from: "courses", localField: "course_id", foreignField: "_id", as: "c" } },
  { $unwind: "$c" },
  { $lookup: { from: "trainers", localField: "c.trainer_id", foreignField: "_id", as: "t" } },
  { $unwind: "$t" },
  { $group: { _id: { trainer: "$t.name", course: "$c.title" }, students: { $sum: 1 }, income: { $sum: "$fee_paid" } } }
]);
