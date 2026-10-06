require_relative 'plan'
require_relative '../errors/errors'

class FreePlan < Plan
  MAX_OFFERS_PER_MONTH = 3

  def name
    'Free'
  end

  def verify_offer_limit(offers_created_this_month)
    raise OfferLimitReachedError, MAX_OFFERS_PER_MONTH if offers_created_this_month >= MAX_OFFERS_PER_MONTH
  end
end
