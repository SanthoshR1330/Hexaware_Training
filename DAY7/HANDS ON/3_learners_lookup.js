db.learners.aggregate([
    {
        $lookup: {
            from: "enrollments",
            localField: "learner_id",
            foreignField: "learner_id",
            as: "enrollment_details"
        }
    },
    {
        $project: {
            _id: 0,
            learner_name: 1,
            enrollment_details: 1
        }
    }
])
