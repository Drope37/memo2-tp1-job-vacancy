require_relative 'plan'

class OpenSourcePlan < Plan
  REQUIRED_EMAIL_DOMAIN = '.org'.freeze
  MAX_ACTIVE_OFFERS = 5

  def name
    'Open Source'
  end

  def valid_email?(email)
    raise OrgEmailRequiredError unless email.end_with?(REQUIRED_EMAIL_DOMAIN)
  end

  def verify_active_offers_limit(active_offers)
    raise ActiveOffersLimitReachedError, MAX_ACTIVE_OFFERS if active_offers >= MAX_ACTIVE_OFFERS
  end
end
