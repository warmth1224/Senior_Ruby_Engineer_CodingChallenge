require 'minitest/autorun'
require_relative '../delivery_rules_engine'
require_relative '../delivery_rule'

class TestDeliveryRulesEngine < Minitest::Test
  def setup
    delivery_tiers = [
      { threshold: 90.00, cost: 0.00 },
      { threshold: 50.00, cost: 2.95 },
      { threshold: 0.00, cost: 4.95 }
    ]
    rules = delivery_tiers.map { |tier| TieredDeliveryRule.new(**tier) }
    @engine = DeliveryRulesEngine.new(rules)
  end

  def test_calculate_delivery_cost_over_90
    assert_equal 0.00, @engine.calculate_delivery_cost(100.00)
  end

  def test_calculate_delivery_cost_over_50
    assert_equal 2.95, @engine.calculate_delivery_cost(75.00)
  end

  def test_calculate_delivery_cost_under_50
    assert_equal 4.95, @engine.calculate_delivery_cost(25.00)
  end

  def test_calculate_delivery_cost_at_thresholds
    assert_equal 0.00, @engine.calculate_delivery_cost(90.00)
    assert_equal 2.95, @engine.calculate_delivery_cost(50.00)
    assert_equal 4.95, @engine.calculate_delivery_cost(0.00)
  end

  def test_calculate_delivery_cost_zero_subtotal
    assert_equal 0.00, @engine.calculate_delivery_cost(0.00) # Zero subtotal should result in free delivery
  end
end

