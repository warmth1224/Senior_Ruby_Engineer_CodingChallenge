# delivery_rule.rb

# Base class for delivery rules (Strategy Pattern)
class DeliveryRule
  def calculate_cost(basket_total)
    raise NotImplementedError, "Subclasses must implement the calculate_cost method"
  end
end

# Concrete implementation for a delivery tier
class TieredDeliveryRule < DeliveryRule
  attr_reader :threshold, :cost

  def initialize(threshold:, cost:)
    @threshold = threshold
    @cost = cost
  end

  def calculate_cost(basket_total)
    # Return the cost if the basket total meets or exceeds the threshold, otherwise nil
    # Only apply the rule if basket_total is strictly greater than 0 for the lowest tier
    # and meets the threshold for other tiers.
    if @threshold == 0.00
      basket_total > 0.00 ? @cost : nil
    else
      basket_total >= @threshold ? @cost : nil
    end
  end
end

