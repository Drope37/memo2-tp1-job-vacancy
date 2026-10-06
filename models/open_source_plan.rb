require_relative '../errors/errors'

class OpenSourcePlan
  def name
    'Open Source'
  end

  def verify_offer_limit(_offers_created_this_month)
    # No limit for OpenSource plan
  end
end
