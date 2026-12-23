db = db.getSiblingDB("TMS_DB");

db.feedback.drop();

db.feedback.insertOne({ studentId: 101, course: "DB101", rating: 4 });
db.feedback.insertMany([
  { studentId: 102, course: "DB101", rating: 5 },
  { studentId: 103, course: "PY101", rating: 2 }
]);

db.feedback.find();
db.feedback.findOne({ studentId: 101 });
db.feedback.find({}, { course: 1, rating: 1, _id: 0 });
db.feedback.find({ rating: { $gte: 4 } });
db.feedback.find({ $or: [ { course: "PY101" }, { rating: 5 } ] });
db.feedback.find({ course: { $in: ["DB101", "PY101"] } });
db.feedback.find({ course: /^DB/ });
db.feedback.find().sort({ rating: -1 }).skip(1).limit(2);
db.feedback.countDocuments({ course: "DB101" });

db.feedback.updateOne({ studentId: 101 }, { $set: { rating: 5 } });
db.feedback.updateMany({ course: "DB101" }, { $inc: { views: 1 } });
db.feedback.updateOne({ studentId: 101 }, { $push: { tags: "helpful" } });

db.feedback.aggregate([
  { $group: { _id: "$course", avgRating: { $avg: "$rating" }, total: { $sum: 1 } } },
  { $sort: { avgRating: -1 } }
]);
db.feedback.find({ studentId: 101 }).explain("executionStats");

db.feedback.deleteOne({ studentId: 103 });
db.feedback.deleteMany({ rating: { $lt: 3 } });

