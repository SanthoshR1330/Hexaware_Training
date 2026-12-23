db.enrollments.aggregate([
    {
        $lookup: {
            from: "learners",
            localField: "learner_id",
            foreignField: "learner_id",
            as: "learner_details"
        }
    },
    {
        $unwind: "$learner_details"
    },
    {
        $project: {
            _id: 0,
            enrollment_id: 1,
            course_name: 1,
            learner_name: "$learner_details.learner_name"
        }
    }
])
