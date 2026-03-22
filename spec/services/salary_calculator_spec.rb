# frozen_string_literal: true

require "rails_helper"

RSpec.describe SalaryCalculator do
  describe "#calculate" do
    it "applies 10% TDS for India" do
      employee = Employee.create!(full_name: "Nitin Pasricha", job_title: "Software Engineer", country: "India", salary: 100_000)

      result = described_class.new(employee, gross_salary: 100_000).calculate

      expect(result[:gross]).to eq(100_000)
      expect(result[:tds]).to eq(10_000)
      expect(result[:net]).to eq(90_000)
    end

    it "applies 12% TDS for United States" do
      employee = Employee.create!(full_name: "John Doe", job_title: "Software Engineer", country: "United States", salary: 100_000)

      result = described_class.new(employee, gross_salary: 100_000).calculate

      expect(result[:gross]).to eq(100_000)
      expect(result[:tds]).to eq(12_000)
      expect(result[:net]).to eq(88_000)
    end

    it "applies no deductions for other countries" do
      employee = Employee.create!(full_name: "Hans Muller", job_title: "Software Engineer", country: "Germany", salary: 100_000)

      result = described_class.new(employee, gross_salary: 100_000).calculate

      expect(result[:gross]).to eq(100_000)
      expect(result[:tds]).to eq(0)
      expect(result[:net]).to eq(100_000)
    end

    it "uses stored salary when gross_salary is not provided" do
      employee = Employee.create!(full_name: "Nitin Pasricha", job_title: "Software Engineer", country: "India", salary: 80_000)

      result = described_class.new(employee).calculate

      expect(result[:gross]).to eq(80_000)
      expect(result[:tds]).to eq(8_000)
      expect(result[:net]).to eq(72_000)
    end
  end
end
