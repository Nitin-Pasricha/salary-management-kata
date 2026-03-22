class Employee < ApplicationRecord
  validates :full_name, :job_title, :country, :salary, presence: true
  validates :salary, numericality: { greater_than_or_equal_to: 0 }

  before_save :downcase_fields

  private

  def downcase_fields
    self.country = country&.downcase
    self.job_title = job_title&.downcase
  end
end
