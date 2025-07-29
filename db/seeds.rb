# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Create sample courses
courses = [
  {
    name: "Introduction to Computer Science",
    short_name: "CS101",
    description: "A comprehensive introduction to computer science fundamentals, programming concepts, and problem-solving techniques."
  },
  {
    name: "Web Development Fundamentals", 
    short_name: "WEB101",
    description: "Learn the basics of HTML, CSS, JavaScript, and modern web development frameworks."
  },
  {
    name: "Data Structures and Algorithms",
    short_name: "CS201", 
    description: "Advanced study of data structures, algorithm design, and computational complexity analysis."
  }
]

courses.each do |course_attrs|
  Course.find_or_create_by(short_name: course_attrs[:short_name]) do |course|
    course.name = course_attrs[:name]
    course.description = course_attrs[:description]
  end
end

# Create admin user
admin_user = Student.find_or_create_by(email: "admin@techuniversity.com") do |student|
  student.name = "Admin User"
  student.password = "password123"
  student.admin = true
end

# Create sample regular user
regular_user = Student.find_or_create_by(email: "student@techuniversity.com") do |student|
  student.name = "John Doe"
  student.password = "password123"
  student.admin = false
end

puts "Seeded #{Course.count} courses"
puts "Seeded #{Student.count} students"
puts "Admin user: #{admin_user.email} (password: password123)"
puts "Regular user: #{regular_user.email} (password: password123)"
