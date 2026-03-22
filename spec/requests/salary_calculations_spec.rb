# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Salary Calculations API", type: :request do
  describe "POST /salary_calculations" do
    it "calculates net salary with India TDS deduction" do
      employee = Employee.create!(full_name: "Nitin Pasricha", job_title: "Software Engineer", country: "India", salary: 100_000)

      post "/salary_calculations",
           params: { employee_id: employee.id, gross_salary: 100_000 },
           as: :json

      expect(response).to have_http_status(:ok)
      json = response.parsed_body
      expect(json["employee_id"]).to eq(employee.id)
      expect(json["country"]).to eq("India")
      expect(json["gross"]).to eq(100_000.0)
      expect(json["tds"]).to eq(10_000.0)
      expect(json["net"]).to eq(90_000.0)
    end

    it "uses stored salary when gross_salary is not provided" do
      employee = Employee.create!(full_name: "Nitin Pasricha", job_title: "Software Engineer", country: "India", salary: 80_000)

      post "/salary_calculations",
           params: { employee_id: employee.id },
           as: :json

      expect(response).to have_http_status(:ok)
      json = response.parsed_body
      expect(json["gross"]).to eq(80_000.0)
      expect(json["tds"]).to eq(8_000.0)
      expect(json["net"]).to eq(72_000.0)
    end

    it "returns 404 when employee does not exist" do
      post "/salary_calculations",
           params: { employee_id: 999 },
           as: :json

      expect(response).to have_http_status(:not_found)
    end

    it "returns 422 when gross_salary is not a valid number" do
      employee = Employee.create!(full_name: "Nitin Pasricha", job_title: "Software Engineer", country: "India", salary: 100_000)

      post "/salary_calculations",
           params: { employee_id: employee.id, gross_salary: "abc" },
           as: :json

      expect(response).to have_http_status(:unprocessable_content)
      json = response.parsed_body
      expect(json["error"]).to eq("gross_salary must be a valid number")
    end
  end
end
