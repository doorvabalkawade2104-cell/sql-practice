// 1. Create Database
use College

// 2. Create Collection
db.createCollection("Students")

// 3. Insert 5 Records
db.Students.insertMany([
    {
        StudRollNo: 1,
        StudName: "Amit",
        Grade: "A",
        Hobbies: ["Reading", "Cricket"],
        Fees: 5000
    },
    {
        StudRollNo: 2,
        StudName: "Anjali",
        Grade: "B",
        Hobbies: ["Dancing", "Singing"],
        Fees: 4000
    },
    {
        StudRollNo: 3,
        StudName: "Priya",
        Grade: "A",
        Hobbies: ["Music", "Reading"],
        Fees: 6000
    },
    {
        StudRollNo: 4,
        StudName: "Ravi",
        Grade: "C",
        Hobbies: ["Football", "Cricket"],
        Fees: 3000
    },
    {
        StudRollNo: 5,
        StudName: "Sneha",
        Grade: "B",
        Hobbies: ["Dancing", "Reading"],
        Fees: 5500
    }
])

// 4. Find All Records
db.Students.find()

// 5. Find One Record
db.Students.findOne()

// 6. Update One Record
db.Students.updateOne(
    {StudRollNo: 1},
    {$set: {Grade: "A+"}}
)

// 7. Update Multiple Records
db.Students.updateMany(
    {Grade: "B"},
    {$set: {Grade: "A"}}
)

// 8. Delete One Record
db.Students.deleteOne({StudRollNo: 4})

// 9. Delete Multiple Records
db.Students.deleteMany({Grade: "C"})

// 10. Count Documents
db.Students.countDocuments()

// 11. Highest Fees First (Descending)
db.Students.find().sort({Fees: -1})

// 12. Lowest Fees First (Ascending)
db.Students.find().sort({Fees: 1})

// 13. Display Third to Fifth Records
db.Students.find().skip(2).limit(3)

// 14. Names Starting with A
db.Students.find({StudName: {$regex: /^A/}})

// 15. Names Ending with I
db.Students.find({StudName: {$regex: /i$/i}})

// 16. Add Element to Array
db.Students.updateOne(
    {StudRollNo: 1},
    {$push: {Hobbies: "Swimming"}}
)

// 17. Group Students by Grade
db.Students.aggregate([
    {$group: {
        _id: "$Grade",
        TotalStudents: {$sum: 1}
    }}
])

// 18. Display Selected Fields (Projection)
db.Students.find(
    {},
    {StudName: 1, Fees: 1, _id: 0}
)

// 19. Insert Record with Current Date
db.Students.insertOne({
    StudRollNo: 6,
    StudName: "Neha",
    Grade: "A",
    Fees: 4500,
    AdmissionDate: new Date()
})