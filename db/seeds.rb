TaskTag.destroy_all
Task.destroy_all
Tag.destroy_all
Course.destroy_all
User.destroy_all

user = User.create!(
  name: "Test User",
  email: "test@example.com",
  password: "password",
  password_confirmation: "password"
)

course = user.courses.create!(
  title: "SEP759",
  description: "Web and mobile application final project"
)

task1 = course.tasks.create!(
  title: "Build login",
  description: "Implement session-based authentication",
  due_date: Date.today + 1,
  status: "Done"
)

task2 = course.tasks.create!(
  title: "Create API",
  description: "Prepare Phase 2 endpoints",
  due_date: Date.today + 3,
  status: "Pending"
)

tag1 = Tag.create!(name: "Urgent")
tag2 = Tag.create!(name: "Project")

TaskTag.create!(task: task1, tag: tag1)
TaskTag.create!(task: task2, tag: tag2)