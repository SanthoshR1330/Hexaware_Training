

use("TMS_DB");

// Insert the sample documents only when that learner_id is not already present.
const sampleFeedback = [
  { learner_id: 101, learner_name: "Amit",  course: "Python", rating: 5 },
  { learner_id: 102, learner_name: "Bhavi", course: "Java",   rating: 4 },
  { learner_id: 103, learner_name: "Ravi",  course: "Python", rating: 3 },
  { learner_id: 104, learner_name: "Neha",  course: "Java",   rating: 5 }
];

const missingFeedback = sampleFeedback.filter(
  doc => db.learner_feedback.countDocuments({ learner_id: doc.learner_id }) === 0
);

if (missingFeedback.length > 0) {
  print("Inserting missing sample feedback documents:");
  printjson(db.learner_feedback.insertMany(missingFeedback));
} else {
  print("Sample feedback documents already exist; no seed documents inserted.");
}

// 1. Find all learners who gave a rating of 5 using $match.
print("\n1. Feedback with rating 5:");
db.learner_feedback.aggregate([
  { $match: { rating: 5 } }
]).forEach(printjson);

// 2. Calculate average rating course-wise using $group.
print("\n2. Average rating course-wise:");
db.learner_feedback.aggregate([
  {
    $group: {
      _id: "$course",
      average_rating: { $avg: "$rating" },
      total_feedback: { $sum: 1 }
    }
  },
  { $sort: { _id: 1 } }
]).forEach(printjson);

// 3. Display feedback sorted by rating (highest rating first) using $sort.
print("\n3. Feedback sorted by rating:");
db.learner_feedback.aggregate([
  { $sort: { rating: -1, learner_name: 1 } }
]).forEach(printjson);

// 4. Display only learner_name, course and rating using $project.
print("\n4. Selected feedback fields:");
db.learner_feedback.aggregate([
  {
    $project: {
      _id: 0,
      learner_name: 1,
      course: 1,
      rating: 1
    }
  }
]).forEach(printjson);
