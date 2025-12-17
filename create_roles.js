// Script để tạo roles trong MongoDB
// Chạy trong MongoDB Compass hoặc mongo shell

// Tạo role ADMIN
db.roles.insertOne({
    name: "ADMIN",
    description: "Administrator role"
});

// Tạo role USER  
db.roles.insertOne({
    name: "USER", 
    description: "Regular user role"
});

// Kiểm tra roles đã tạo
db.roles.find();