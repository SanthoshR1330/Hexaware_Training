db.createView(
    "vw_course_feedback",
    "learner_feedback",
    [
        {
            $group: {
                _id: "$course",
                total_feedback: { $sum: 1 },
                average_rating: { $avg: "$rating" }
            }
        },
        {
            $sort: { average_rating: -1 }
        }
    ]
);