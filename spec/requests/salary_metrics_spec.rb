# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Salary Metrics API", type: :request do
  before do
    Employee.create!(full_name: "Nitin Pasricha", job_title: "Software Engineer", country: "India", salary: 80_000)
    Employee.create!(full_name: "Rahul Sharma", job_title: "Software Engineer", country: "India", salary: 120_000)
    Employee.create!(full_name: "Priya Singh", job_title: "Product Manager", country: "India", salary: 100_000)
    Employee.create!(full_name: "John Doe", job_title: "Software Engineer", country: "United States", salary: 150_000)
  end

  describe "GET /salary_metrics?country=..." do
    it "returns min, max, and average salary for a given country" do
      get "/salary_metrics", params: { country: "India" }

      expect(response).to have_http_status(:ok)
      json = response.parsed_body
      expect(json["country"]).to eq("India")
      expect(json["min"]).to eq(80_000)
      expect(json["max"]).to eq(120_000)
      expect(json["avg"]).to eq(100_000)
    end

    it "returns zeroes when no employees exist for the country" do
      get "/salary_metrics", params: { country: "Germany" }

      expect(response).to have_http_status(:ok)
      json = response.parsed_body
      expect(json["country"]).to eq("Germany")
      expect(json["min"]).to eq(0)
      expect(json["max"]).to eq(0)
      expect(json["avg"]).to eq(0)
    end

  end

  describe "GET /salary_metrics?job_title=..." do
    it "returns average salary for a given job title" do
      get "/salary_metrics", params: { job_title: "Software Engineer" }

      expect(response).to have_http_status(:ok)
      json = response.parsed_body
      expect(json["job_title"]).to eq("Software Engineer")
      expect(json["avg"]).to be_within(0.01).of(116_666.67)
    end

    it "returns zero when no employees exist with the job title" do
      get "/salary_metrics", params: { job_title: "Designer" }

      expect(response).to have_http_status(:ok)
      json = response.parsed_body
      expect(json["job_title"]).to eq("Designer")
      expect(json["avg"]).to eq(0)
    end
  end

  describe "GET /salary_metrics with no params" do
    it "returns 422 when neither country nor job_title is provided" do
      get "/salary_metrics"

      expect(response).to have_http_status(:unprocessable_content)
      json = response.parsed_body
      expect(json["error"]).to eq("Either country or job_title must be provided")
    end
  end
end
