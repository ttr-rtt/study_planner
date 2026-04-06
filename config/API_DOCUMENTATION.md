# Study Planner API Documentation

## Base URL

http://127.0.0.1:3000

---

## 1. Sign Up

### Request

curl -X POST http://127.0.0.1:3000/api/signup \
 -H "Content-Type: application/json" \
 -d '{
"user": {
"name": "API User",
"email": "apiuser@example.com",
"password": "password",
"password_confirmation": "password"
}
}'

### Response

{
"errors": ["Email has already been taken"]
}

## 2. Login

curl -X POST http://127.0.0.1:3000/api/login \
 -H "Content-Type: application/json" \
 -d '{
"email": "test@example.com",
"password": "password"
}' \
 -c cookies.txt

### Response

{
"message": "Logged in successfully.",
"user": {
"id": 2,
"name": "Test User",
"email": "test@example.com"
}
}

## 3. Get All Courses

curl http://127.0.0.1:3000/api/courses -b cookies.txt

### Response

[
{
"id": 2,
"title": "SEP759",
"description": "Web and mobile application final project"
}
]

## 4. Get One Course

curl http://127.0.0.1:3000/api/courses/2 -b cookies.txt

### Response

{
"id": 2,
"title": "SEP759",
"description": "Web and mobile application final project",
"tasks": [
{
"id": 2,
"title": "Build login",
"description": "Implement session-based authentication",
"due_date": "2026-04-05",
"status": "Done"
},
{
"id": 3,
"title": "Create API",
"description": "Prepare Phase 2 endpoints",
"due_date": "2026-04-07",
"status": "Pending"
},
{
"id": 4,
"title": "Final Report",
"description": "Prepare submission",
"due_date": "2026-04-01",
"status": "Pending"
}
]
}

## 5. Get Tasks for a Course

curl http://127.0.0.1:3000/api/courses/2/tasks -b cookies.txt

### Response

[
{
"id": 2,
"title": "Build login",
"description": "Implement session-based authentication",
"due_date": "2026-04-05",
"status": "Done"
},
{
"id": 3,
"title": "Create API",
"description": "Prepare Phase 2 endpoints",
"due_date": "2026-04-07",
"status": "Pending"
},
{
"id": 4,
"title": "Final Report",
"description": "Prepare submission",
"due_date": "2026-04-01",
"status": "Pending"
}
]

## 6. Get One Task

curl http://127.0.0.1:3000/api/courses/2/tasks/2 -b cookies.txt

### Response

{
"id": 2,
"title": "Build login",
"description": "Implement session-based authentication",
"due_date": "2026-04-05",
"status": "Done",
"tags": [
{
"id": 1,
"name": "Urgent"
}
]
}
