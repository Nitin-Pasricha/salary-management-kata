class SalaryCalculator
  TDS_RATES = {
    "India" => 0.10,
    "United States" => 0.12
  }.freeze

  def initialize(employee, gross_salary: nil)
    @country = employee.country
    @gross = (gross_salary || employee.salary).to_f
  end

  def calculate
    tds = @gross * tds_rate
    net = @gross - tds

    { gross: @gross, tds: tds, net: net }
  end

  private

  def tds_rate
    TDS_RATES.fetch(@country, 0)
  end
end
