class SalaryMetricsController < ApplicationController
  def index
    country = params[:country]
    job_title = params[:job_title]
    if country.present?
      result = { country: country }.merge(SalaryMetrics.by_country(country))
    elsif job_title.present?
      result = { job_title: job_title }.merge(SalaryMetrics.by_job_title(job_title))
    else
      return render json: { error: "Either country or job_title must be provided" }, status: :unprocessable_content
    end
    render json: result
  end
end
