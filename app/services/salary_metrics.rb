class SalaryMetrics
  def self.by_country(country)
    salaries = Employee.where(country: country).pluck(:salary).map(&:to_f)

    if salaries.empty?
      { min: 0, max: 0, avg: 0 }
    else
      min, max = salaries.minmax
      { min: min, max: max, avg: salaries.sum / salaries.size }
    end
  end

  def self.by_job_title(job_title)
    salaries = Employee.where(job_title: job_title).pluck(:salary).map(&:to_f)

    if salaries.empty?
      { avg: 0 }
    else
      { avg: salaries.sum / salaries.size }
    end
  end
end
