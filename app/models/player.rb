class Player < ApplicationRecord
  POSITIONS = %w[QB RB WR TE DST].freeze

  validates :name, presence: true
  validates :position, presence: true, inclusion: { in: POSITIONS }
  validates :salary, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :team, presence: true
  validates :projected_points, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
