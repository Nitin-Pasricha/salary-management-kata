class EmployeesController < ApplicationController
  def index
    employees = Employee.all
    render json: employees
  end

  def show
    employee = Employee.find(params[:id])
    render json: employee
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Employee with id #{params[:id]} not found" }, status: :not_found
  end

  def update
    employee = Employee.find(params[:id])

    if employee.update(employee_params)
      render json: employee
    else
      render json: { errors: employee.errors }, status: :unprocessable_content
    end
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Employee with id #{params[:id]} not found" }, status: :not_found
  end

  def destroy
    employee = Employee.find(params[:id])
    employee.destroy
    render json: { message: "Employee with id #{params[:id]} deleted successfully" }
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Employee with id #{params[:id]} not found" }, status: :not_found
  end

  def create
    employee = Employee.new(employee_params)

    if employee.save
      render json: employee, status: :created
    else
      render json: { errors: employee.errors }, status: :unprocessable_content
    end
  end

  private

  def employee_params
    params.require(:employee).permit(:full_name, :job_title, :country, :salary)
  end
end
