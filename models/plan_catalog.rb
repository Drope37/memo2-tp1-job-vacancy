require_relative 'free_plan'
require_relative 'premium_plan'
require_relative '../errors/errors'

class PlanCatalog
  PLANS = [FreePlan.new, PremiumPlan.new].freeze

  def self.default
    FreePlan.new
  end

  def self.named(name)
    PLANS.find { |plan| plan.name == name } || raise(UnknownPlanError)
  end
end
