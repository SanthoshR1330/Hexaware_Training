db.enrollments.aggregate([
  { $lookup: {
      from: "learners",
      let: { learnerId: "$learner_id" },
      pipeline: [
        { $match: { $expr: { $eq: ["$learner_id", "$$learnerId"] } } },
        { $project: { learner_name: 1, city: 1 } }
      ],
      as: "learner_details"
  } },
  { $project: { learner_id: 1, learner_details: 1 } }
]);
