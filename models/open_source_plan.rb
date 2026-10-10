require_relative 'plan'

class OpenSourcePlan < Plan
  REQUIRED_EMAIL_DOMAIN = '.org'.freeze

  def name
    'Open Source'
  end

  def valid_email?(email)
    raise OrgEmailRequiredError unless email.end_with?(REQUIRED_EMAIL_DOMAIN)
  end
end
