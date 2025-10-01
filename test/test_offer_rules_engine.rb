require 'minitest/autorun'
require_relative '../offer_rules_engine'
require_relative '../offer_rule'
require_relative '../product'

class TestOfferRulesEngine < Minitest::Test
  def setup
    @red_widget = Product.new(code: 'R01', name: 'Red Widget', price: 32.95)
    @green_widget = Product.new(code: 'G01', name: 'Green Widget', price: 24.95)
    @blue_widget = Product.new(code: 'B01', name: 'Blue Widget', price: 7.95)
  end

  def test_calculate_discount_with_red_widget_offer
    offer_engine = OfferRulesEngine.new([RedWidgetOffer.new])
    basket_items = [@red_widget, @red_widget, @green_widget]
    # Expected discount from RedWidgetOffer: 32.95 / 2 = 16.48
    assert_equal 16.48, offer_engine.calculate_discount(basket_items)
  end

  def test_calculate_discount_with_no_offers
    offer_engine = OfferRulesEngine.new([])
    basket_items = [@red_widget, @green_widget]
    assert_equal 0.0, offer_engine.calculate_discount(basket_items)
  end

  def test_calculate_discount_with_multiple_offers
    # For now, we only have one offer. If more were added, this test would expand.
    # Assuming another offer `AnotherOffer` that gives a fixed discount of 5.00
    # class AnotherOffer < OfferRule
    #   def apply(basket_items)
    #     5.00
    #   end
    # end
    # offer_engine = OfferRulesEngine.new([RedWidgetOffer.new, AnotherOffer.new])
    # basket_items = [@red_widget, @red_widget, @green_widget]
    # assert_equal (16.48 + 5.00), offer_engine.calculate_discount(basket_items)
    skip "Skipping test for multiple offers as only one offer is implemented"
  end
end

