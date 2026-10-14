class Applicant
  attr_accessor :email, :name, :surname, :birth_date
  attr_reader :linkedin_profile_url

  BIRTH_DATE_FORMAT = '%Y-%m-%d'.freeze
  LINKEDIN_PROFILE_URL_REGEX = %r{\A(https://)?(www\.)?linkedin\.com/in/[a-zA-Z0-9\-_]+\z}

  def initialize(email:, name:, surname:, birth_date:, linkedin_profile_url: nil)
    validate_linkedin_profile(linkedin_profile_url) unless linkedin_profile_url.nil?
    @email = email.to_s.downcase
    @name = name
    @surname = surname
    @birth_date = birth_date
    @linkedin_profile_url = normalize_linkedin_profile(linkedin_profile_url)
  end

  def parsed_birth_date
    Date.strptime(birth_date, BIRTH_DATE_FORMAT)
  end

  def minor?(as_of:)
    return false if birth_date.blank?

    born_on = parsed_birth_date
    return false if born_on > as_of

    age(as_of:) < 18
  end

  def age(as_of:)
    years = as_of.year - parsed_birth_date.year
    years -= 1 if as_of < parsed_birth_date.next_year(years)
    years
  end

  private

  def validate_linkedin_profile(linkedin_profile_url)
    raise InvalidLinkedInProfileError unless linkedin_profile_url.match?(LINKEDIN_PROFILE_URL_REGEX)
  end

  def normalize_linkedin_profile(linkedin_profile_url)
    return if linkedin_profile_url.nil?

    linkedin_profile_url.start_with?('https://') ? linkedin_profile_url : "https://#{linkedin_profile_url}"
  end
end
