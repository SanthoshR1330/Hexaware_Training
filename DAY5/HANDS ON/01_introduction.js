db = db.getSiblingDB("TMS_DB");

db.adminCommand({ listDatabases: 1 });
db.version();
db.getName();

db.stats();

