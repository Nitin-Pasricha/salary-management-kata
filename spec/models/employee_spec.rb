# frozen_string_literal: true

require "rails_helper"

# String describe so this file loads before `app/models/employee.rb` exists.
RSpec.describe "Employee", type: :model do
  it "is defined as an ActiveRecord model" do
    expect(Object.const_defined?(:Employee)).to be true
    expect(Employee.superclass).to eq(ApplicationRecord)
  end

  it "persists with full_name, job_title, country, and salary" do
    employee = Employee.create!(
      full_name: "Nitin Pasricha",
      job_title: "Software Engineer",
      country: "India",
      salary: 100_000
    )

    expect(employee).to be_persisted
    expect(employee.full_name).to eq("Nitin Pasricha")
    expect(employee.job_title).to eq("Software Engineer")
    expect(employee.country).to eq("India")
    expect(employee.salary).to eq(100_000)
  end
end
