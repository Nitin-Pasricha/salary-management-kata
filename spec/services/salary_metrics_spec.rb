# frozen_string_literal: true

require "rails_helper"

RSpec.describe SalaryMetrics do
  before do
    Employee.create!(full_name: "Nitin Pasricha", job_title: "Software Engineer", country: "India", salary: 80_000)
    Employee.create!(full_name: "Rahul Sharma", job_title: "Software Engineer", country: "India", salary: 120_000)
    Employee.create!(full_name: "Priya Singh", job_title: "Product Manager", country: "India", salary: 100_000)
    Employee.create!(full_name: "John Doe", job_title: "Software Engineer", country: "United States", salary: 150_000)
  end

  describe ".by_country" do
    it "returns min, max, and average salary for a given country" do
      result = described_class.by_country("India")

      expect(result[:min]).to eq(80_000)
      expect(result[:max]).to eq(120_000)
      expect(result[:avg]).to eq(100_000)
    end

    it "returns zeroes when no employees exist for the country" do
      result = described_class.by_country("Germany")

      expect(result[:min]).to eq(0)
      expect(result[:max]).to eq(0)
      expect(result[:avg]).to eq(0)
    end
  end
end
