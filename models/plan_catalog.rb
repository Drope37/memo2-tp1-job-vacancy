require_relative 'free_plan'
require_relative 'premium_plan'
require_relative 'open_source_plan'
require_relative '../errors/errors'

class PlanCatalog
  PLANS = [FreePlan.new, PremiumPlan.new, OpenSourcePlan.new].freeze

  def self.default
    FreePlan.new
  end

  def self.named(name)
    PLANS.find { |plan| plan.name == name } || raise(UnknownPlanError)
  end

  def self.names
    PLANS.map(&:name)
  end
end
