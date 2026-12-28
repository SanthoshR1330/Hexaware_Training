use("TMS_DB_ONE");

// Add JSON Schema validation to selected collections.
// Run after collections.js and before seed_data.js for strict insert-time validation.
// If seed_data.js has already run, the validator still applies to future writes.

db.runCommand({
  collMod:"learners",
  validator:{
    $jsonSchema:{
      bsonType:"object",
      required:["_id","name","email","age","city"],
      properties:{
        _id:{bsonType:"int"},
        name:{bsonType:"string", minLength:1},
        email:{bsonType:"string", pattern:"^[^@]+@[^@]+\\\\.[^@]+$"},
        age:{bsonType:"int", minimum:18},
        city:{bsonType:"string"}
      }
    }
  },
  validationLevel:"strict",
  validationAction:"error"
});

db.runCommand({
  collMod:"courses",
  validator:{
    $jsonSchema:{
      bsonType:"object",
      required:["_id","name","durationDays","fee"],
      properties:{
        _id:{bsonType:"int"},
        name:{bsonType:"string"},
        durationDays:{bsonType:"int", minimum:1},
        fee:{bsonType:["int","long","double","decimal"], minimum:0.01}
      }
    }
  },
  validationLevel:"strict",
  validationAction:"error"
});

db.runCommand({
  collMod:"learner_feedback",
  validator:{
    $jsonSchema:{
      bsonType:"object",
      required:["learnerId","course","rating","comment"],
      properties:{
        learnerId:{bsonType:"int"},
        course:{bsonType:"string"},
        rating:{bsonType:"int", minimum:1, maximum:5},
        comment:{bsonType:"string"}
      }
    }
  },
  validationLevel:"strict",
  validationAction:"error"
});

// Indexes for uniqueness and common lookups.
db.learners.createIndex({email:1},{unique:true});
db.trainers.createIndex({email:1},{unique:true});
db.enrollments.createIndex({learnerId:1,batchId:1},{unique:true});
db.attendance.createIndex({enrollmentId:1,date:1},{unique:true});
db.attendance.createIndex({date:1,status:1});

print("Validation rules and indexes configured.");
