class Todo < ApplicationRecord
  CATEGORIES = [ "work", "study", "home chores", "personal" ].freeze

  validates :description, presence: true
  validates :category, inclusion: { in: CATEGORIES }, allow_blank: true

  scope :with_category, ->(category) {
    category.present? ? where(category: category) : all
  }
end
