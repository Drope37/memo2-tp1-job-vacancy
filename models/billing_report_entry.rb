class BillingReportEntry
  attr_reader :offers, :active_offers

  def initialize(user:, offers:, active_offers:)
    @user = user
    @offers = offers
    @active_offers = active_offers
  end

  def email
    @user.email
  end

  def plan_name
    @user.plan.name
  end

  def amount
    @user.plan.monthly_cost(active_offers)
  end
end
