class SalaryCalculationsController < ApplicationController
  def create
    employee = Employee.find(params[:employee_id])

    if params[:gross_salary].present? && !numeric?(params[:gross_salary])
      return render json: { error: "gross_salary must be a valid number" }, status: :unprocessable_content
    end

    gross_salary = params[:gross_salary]&.to_f
    calculator = SalaryCalculator.new(employee, gross_salary: gross_salary.presence)
    result = calculator.calculate

    render json: {
      employee_id: employee.id,
      country: employee.country,
      gross: result[:gross],
      tds: result[:tds],
      net: result[:net]
    }
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Employee with id #{params[:employee_id]} not found" }, status: :not_found
  end

  private

  def numeric?(value)
    Float(value)
    true
  rescue ArgumentError, TypeError
    false
  end
end
