class Student < ApplicationRecord
  validates :name, presence: true, uniqueness: true, length: { maximum: 50, minimum: 2 }
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, presence: true, length: { minimum: 6 }
  has_secure_password
  has_many :student_courses, dependent: :destroy
  has_many :courses, through: :student_courses

  # Admin helper methods
  def admin?
    admin == true
  end

  def make_admin!
    update(admin: true)
  end

  def remove_admin!
    update(admin: false)
  end
end