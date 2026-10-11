require_relative 'plan'

class PremiumPlan < Plan
  MONTHLY_FEE = 100

  def name
    'Premium'
  end

  def monthly_cost(_active_offers)
    MONTHLY_FEE
  end
end
