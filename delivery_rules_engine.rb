require_relative 'delivery_rule'

class DeliveryRulesEngine
  def initialize(rules)
    @rules = rules.sort_by { |rule| -rule.threshold } # Sort by threshold descending
  end

  def calculate_delivery_cost(basket_subtotal)
    @rules.each do |rule|
      cost = rule.calculate_cost(basket_subtotal)
      return cost unless cost.nil?
    end
    # If no rule matches (e.g., subtotal is 0), delivery is free.
    0.0
  end
end

