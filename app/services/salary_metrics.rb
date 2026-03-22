class SalaryMetrics
  def self.by_country(country)
    salaries = Employee.where(country: country).pluck(:salary)
    
    if salaries.empty?
      { min: 0, max: 0, avg: 0 }
    else
      min, max = salaries.minmax
      { min: min, max: max, avg: salaries.sum / salaries.size.to_f }
    end
  end
end