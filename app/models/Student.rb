class Student < ApplicationRecord
  validates :name, presence: true, uniqueness: true, length: { maximum: 50, minimum: 2 }
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, presence: true, length: { minimum: 6 }
  has_secure_password
end