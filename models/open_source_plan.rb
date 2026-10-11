require_relative 'plan'

class OpenSourcePlan < Plan
  REQUIRED_EMAIL_DOMAIN = '.org'.freeze
  FREE_ACTIVE_OFFERS = 5
  COST_PER_EXTRA_ACTIVE_OFFER = 2

  def name
    'Open Source'
  end

  def valid_email?(email)
    raise OrgEmailRequiredError unless email.end_with?(REQUIRED_EMAIL_DOMAIN)
  end

  def monthly_cost(active_offers)
    extra_active_offers = [active_offers - FREE_ACTIVE_OFFERS, 0].max
    extra_active_offers * COST_PER_EXTRA_ACTIVE_OFFER
  end
end
