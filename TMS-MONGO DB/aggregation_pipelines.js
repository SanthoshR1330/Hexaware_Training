use("TMS_DB_ONE");

// 1. Enrollment count by batch
db.enrollments.aggregate([
  {$group:{_id:"$batchId", totalEnrollments:{$sum:1}}},
  {$sort:{totalEnrollments:-1}}
]);

// 2. Course-wise enrollment report using $lookup
db.batches.aggregate([
  {$lookup:{from:"courses",localField:"courseId",foreignField:"_id",as:"course"}},
  {$unwind:"$course"},
  {$lookup:{from:"enrollments",localField:"_id",foreignField:"batchId",as:"enrollments"}},
  {$project:{_id:0,batchName:"$name",courseName:"$course.name",totalLearners:{$size:"$enrollments"}}},
  {$sort:{totalLearners:-1}}
]);

// 3. Attendance summary by status
db.attendance.aggregate([
  {$group:{_id:"$status", totalRecords:{$sum:1}}},
  {$sort:{totalRecords:-1}}
]);

// 4. Average assessment score by assessment
db.assessment_scores.aggregate([
  {$group:{_id:"$assessmentName",averageScore:{$avg:"$score"},highestScore:{$max:"$score"},lowestScore:{$min:"$score"}}},
  {$sort:{averageScore:-1}}
]);

// 5. Learner details with enrollment and batch information
db.enrollments.aggregate([
  {$lookup:{from:"learners",localField:"learnerId",foreignField:"_id",as:"learner"}},
  {$unwind:"$learner"},
  {$lookup:{from:"batches",localField:"batchId",foreignField:"_id",as:"batch"}},
  {$unwind:"$batch"},
  {$project:{_id:0,enrollmentId:"$_id",learnerName:"$learner.name",batchName:"$batch.name",status:1}}
]);

// 6. Feedback rating summary
db.learner_feedback.aggregate([
  {$group:{_id:"$course",totalFeedback:{$sum:1},averageRating:{$avg:"$rating"}}},
  {$sort:{averageRating:-1}}
]);
