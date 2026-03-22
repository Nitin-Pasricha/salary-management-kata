# frozen_string_literal: true

require "rails_helper"

RSpec.describe "Employees API", type: :request do
  describe "POST /employees" do
    it "creates an employee and returns 201" do
      post "/employees",
           params: {
             employee: {
               full_name: "Nitin Pasricha",
               job_title: "Software Engineer",
               country: "India",
               salary: 100_000
             }
           },
           as: :json

      expect(response).to have_http_status(:created)
      json = response.parsed_body
      expect(json["full_name"]).to eq("Nitin Pasricha")
      expect(json["job_title"]).to eq("Software Engineer")
      expect(json["country"]).to eq("India")
      expect(json["salary"]).to eq("100000.0")
      expect(json["id"]).to be_present
    end

    it "returns 422 with errors when required fields are missing" do
      post "/employees",
           params: { employee: { full_name: "", job_title: "", country: "", salary: nil } },
           as: :json

      expect(response).to have_http_status(:unprocessable_content)
      json = response.parsed_body
      expect(json["errors"]["full_name"]).to include("can't be blank")
      expect(json["errors"]["job_title"]).to include("can't be blank")
      expect(json["errors"]["country"]).to include("can't be blank")
      expect(json["errors"]["salary"]).to include("can't be blank")
    end

    it "returns 400 when employee params are missing entirely" do
      post "/employees",
           params: {},
           as: :json

      expect(response).to have_http_status(:bad_request)
    end
  end

  describe "GET /employees" do
    it "returns a list of all employees" do
      Employee.create!(full_name: "Nitin Pasricha", job_title: "Software Engineer", country: "India", salary: 100_000)
      Employee.create!(full_name: "Rahul Sharma", job_title: "Product Manager", country: "India", salary: 120_000)

      get "/employees", as: :json

      expect(response).to have_http_status(:ok)
      json = response.parsed_body
      expect(json.size).to eq(2)

      full_names = json.map { |e| e["full_name"] }
      expect(full_names).to contain_exactly("Nitin Pasricha", "Rahul Sharma")
    end

    it "returns an empty array when no employees exist" do
      get "/employees", as: :json

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to eq([])
    end
  end

  describe "GET /employees/:id" do
    it "returns the employee" do
      employee = Employee.create!(full_name: "Nitin Pasricha", job_title: "Software Engineer", country: "India", salary: 100_000)

      get "/employees/#{employee.id}", as: :json

      expect(response).to have_http_status(:ok)
      json = response.parsed_body
      expect(json["full_name"]).to eq("Nitin Pasricha")
      expect(json["id"]).to eq(employee.id)
    end

    it "returns 404 when employee does not exist" do
      get "/employees/999", as: :json

      expect(response).to have_http_status(:not_found)
    end
  end
end
