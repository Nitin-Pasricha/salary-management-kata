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
    expect(employee.job_title).to eq("software engineer")
    expect(employee.country).to eq("india")
    expect(employee.salary).to eq(100_000)
  end

  describe "validations" do
    it "is invalid without a full_name" do
      employee = Employee.new(job_title: "Software Engineer", country: "India", salary: 100_000)
      expect(employee).not_to be_valid
      expect(employee.errors[:full_name]).to include("can't be blank")
    end

    it "is invalid without a job_title" do
      employee = Employee.new(full_name: "Nitin Pasricha", country: "India", salary: 100_000)
      expect(employee).not_to be_valid
      expect(employee.errors[:job_title]).to include("can't be blank")
    end

    it "is invalid without a country" do
      employee = Employee.new(full_name: "Nitin Pasricha", job_title: "Software Engineer", salary: 100_000)
      expect(employee).not_to be_valid
      expect(employee.errors[:country]).to include("can't be blank")
    end

    it "is invalid without a salary" do
      employee = Employee.new(full_name: "Nitin Pasricha", job_title: "Software Engineer", country: "India")
      expect(employee).not_to be_valid
      expect(employee.errors[:salary]).to include("can't be blank")
    end

    it "is invalid with a negative salary" do
      employee = Employee.new(full_name: "Nitin Pasricha", job_title: "Software Engineer", country: "India", salary: -5000)
      expect(employee).not_to be_valid
      expect(employee.errors[:salary]).to include("must be greater than or equal to 0")
    end
  end

  describe "normalization" do
    it "downcases country and job_title before saving" do
      employee = Employee.create!(
        full_name: "Nitin Pasricha",
        job_title: "Software Engineer",
        country: "India",
        salary: 100_000
      )

      expect(employee.country).to eq("india")
      expect(employee.job_title).to eq("software engineer")
    end
  end
end
