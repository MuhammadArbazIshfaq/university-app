class Course < ApplicationRecord
  validates :name, presence: true , length: { maximum: 100, minimum: 3 }
  validates :description, length: { maximum: 500, minimum: 10 }
  validates :short_name, presence: true, length: { maximum: 10, minimum: 2 }
has_many :student_courses, dependent: :destroy
  has_many :students, through: :student_courses
end
