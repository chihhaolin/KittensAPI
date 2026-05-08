class Kitten < ApplicationRecord
  validates :name, presence: true
  validates :age, :cuteness, :softness,
    numericality: { only_integer: true, greater_than_or_equal_to: 0 },
    allow_nil: true
end
