class JobApplicationForm
  attr_accessor :applicant_email, :job_offer, :applicant_name, :applicant_surname, :applicant_birth_date,
                :linkedin_profile_url

  def initialize(params = {})
    @applicant_email = params[:applicant_email]
    @job_offer = params[:job_offer]
    @applicant_name = params[:applicant_name]
    @applicant_surname = params[:applicant_surname]
    @applicant_birth_date = params[:applicant_birth_date]
    @linkedin_profile_url = params[:linkedin_profile_url]
  end

  def applicant_data
    {
      email: applicant_email,
      name: applicant_name,
      surname: applicant_surname,
      birth_date: applicant_birth_date,
      linkedin_profile_url:
    }
  end
end
