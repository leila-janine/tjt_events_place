class User < ApplicationRecord
  has_secure_password
  has_many :events, dependent: :destroy
  
  # 0 = user, 1 = admin
  enum role: [:user, :admin]

  validates :email, presence: true, uniqueness: true
end