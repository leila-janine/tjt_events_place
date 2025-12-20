class Event < ApplicationRecord
  belongs_to :user
  has_many :registrations, dependent: :destroy

  validates :name, presence: true
  validates :date, presence: true
  validates :location, presence: true
  
  # Custom validation to ensure date is in the future
  validate :date_cannot_be_in_the_past

  def date_cannot_be_in_the_past
    if date.present? && date < Time.now
      errors.add(:date, "can't be in the past")
    end
  end
end