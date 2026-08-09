class Category < ApplicationRecord
  has_many :expenses, dependent: :destroy

  before_validation :capitalize_name

  validates :name, presence: true, uniqueness: true

  private

  def capitalize_name
    return if name.blank?

    stripped = name.strip
    self.name = stripped[0].upcase + stripped[1..]
  end
end