const admin = require("firebase-admin/app");
admin.initializeApp();

const testFunctions = require("./test_functions.js");
exports.testFunctions = testFunctions.testFunctions;
