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
  end
end
