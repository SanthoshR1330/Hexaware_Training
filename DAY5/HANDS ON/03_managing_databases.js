db = db.getSiblingDB("TMS_DB");

db.managing_demo.insertOne({ note: "first write" });
db.adminCommand({ listDatabases: 1 });
db.getName();
db.getCollectionNames();
db.stats();
db.managing_demo.drop();

