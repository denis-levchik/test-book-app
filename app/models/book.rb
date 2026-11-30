class Book < ApplicationRecord
  validates :author, presence: true
  validates :name, presence: true
  validates :year, presence: true, numericality: { only_integer: true, greater_than: 0 }
end
