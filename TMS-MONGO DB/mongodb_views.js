use("TMS_DB_ONE");

// View: course-wise feedback summary
if (db.getCollectionInfos({name:"vw_course_feedback"}).length > 0) {
  db.vw_course_feedback.drop();
}
db.createView(
  "vw_course_feedback",
  "learner_feedback",
  [
    {$group:{
      _id:"$course",
      totalFeedback:{$sum:1},
      averageRating:{$avg:"$rating"}
    }},
    {$sort:{averageRating:-1}}
  ]
);

print("Course feedback view:");
db.vw_course_feedback.find();

// View: learner enrollment details
if (db.getCollectionInfos({name:"vw_learner_enrollment"}).length > 0) {
  db.vw_learner_enrollment.drop();
}
db.createView(
  "vw_learner_enrollment",
  "enrollments",
  [
    {$lookup:{from:"learners",localField:"learnerId",foreignField:"_id",as:"learner"}},
    {$unwind:"$learner"},
    {$lookup:{from:"batches",localField:"batchId",foreignField:"_id",as:"batch"}},
    {$unwind:"$batch"},
    {$project:{
      _id:0,
      enrollmentId:"$_id",
      learnerName:"$learner.name",
      learnerEmail:"$learner.email",
      batchName:"$batch.name",
      enrollmentStatus:"$status"
    }}
  ]
);

print("Learner enrollment view:");
db.vw_learner_enrollment.find();
