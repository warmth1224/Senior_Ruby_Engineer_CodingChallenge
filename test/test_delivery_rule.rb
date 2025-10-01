require 'minitest/autorun'
require_relative '../delivery_rule'

class TestDeliveryRule < Minitest::Test
  def test_tiered_delivery_rule_initialization
    rule = TieredDeliveryRule.new(threshold: 50.00, cost: 2.95)
    assert_equal 50.00, rule.threshold
    assert_equal 2.95, rule.cost
  end

  def test_tiered_delivery_rule_calculation
    rule1 = TieredDeliveryRule.new(threshold: 90.00, cost: 0.00)
    rule2 = TieredDeliveryRule.new(threshold: 50.00, cost: 2.95)
    rule3 = TieredDeliveryRule.new(threshold: 0.00, cost: 4.95)

    # Test rule1
    assert_equal 0.00, rule1.calculate_cost(100.00)
    assert_nil rule1.calculate_cost(80.00)

    # Test rule2
    assert_equal 2.95, rule2.calculate_cost(70.00)
    assert_nil rule2.calculate_cost(40.00)

    # Test rule3
    assert_equal 4.95, rule3.calculate_cost(30.00)
    assert_equal 4.95, rule3.calculate_cost(0.00) # Should apply for any positive amount
  end
end

