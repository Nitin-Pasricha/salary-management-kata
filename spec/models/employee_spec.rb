# frozen_string_literal: true

require "rails_helper"

# String describe so this file loads before `app/models/employee.rb` exists.
RSpec.describe "Employee", type: :model do
  it "is defined as an ActiveRecord model" do
    expect(Object.const_defined?(:Employee)).to be true
    expect(Employee.superclass).to eq(ApplicationRecord)
  end
end
