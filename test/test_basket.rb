require 'minitest/autorun'
require_relative '../basket'
require_relative '../product'
require_relative '../product_catalog'
require_relative '../delivery_rule'
require_relative '../delivery_rules_engine'
require_relative '../offer_rule'
require_relative '../offer_rules_engine'

class TestBasket < Minitest::Test
  def setup
    # Setup Product Catalog
    product_data = [
      { code: 'R01', name: 'Red Widget', price: 32.95 },
      { code: 'G01', name: 'Green Widget', price: 24.95 },
      { code: 'B01', name: 'Blue Widget', price: 7.95 }
    ]
    @product_catalog = ProductCatalog.new(product_data)

    # Setup Delivery Rules Engine
    delivery_tiers = [
      { threshold: 90.00, cost: 0.00 },
      { threshold: 50.00, cost: 2.95 },
      { threshold: 0.00, cost: 4.95 }
    ]
    delivery_rules = delivery_tiers.map { |tier| TieredDeliveryRule.new(**tier) }
    @delivery_rules_engine = DeliveryRulesEngine.new(delivery_rules)

    # Setup Offer Rules Engine
    offers = [RedWidgetOffer.new]
    @offer_rules_engine = OfferRulesEngine.new(offers)
  end

  def create_basket
    Basket.new(
      product_catalog: @product_catalog,
      delivery_rules_engine: @delivery_rules_engine,
      offer_rules_engine: @offer_rules_engine
    )
  end

  def test_basket_example_1
    basket = create_basket
    basket.add('B01')
    basket.add('G01')
    assert_equal 37.85, basket.total
  end

  def test_basket_example_2
    basket = create_basket
    basket.add('R01')
    basket.add('R01')
    assert_equal 54.37, basket.total
  end

  def test_basket_example_3
    basket = create_basket
    basket.add('R01')
    basket.add('G01')
    assert_equal 60.85, basket.total
  end

  def test_basket_example_4
    basket = create_basket
    basket.add('B01')
    basket.add('B01')
    basket.add('R01')
    basket.add('R01')
    basket.add('R01')
    assert_equal 98.27, basket.total
  end

  def test_basket_empty
    basket = create_basket
    assert_equal 0.00, basket.total
  end

  def test_basket_single_item
    basket = create_basket
    basket.add('R01')
    # R01 price: 32.95, Delivery: 4.95 (under $50)
    assert_equal (32.95 + 4.95).round(2), basket.total
  end

  def test_basket_non_existent_product
    basket = create_basket
    # Expect a warning, but total should still calculate based on existing items
    basket.add('X99')
    assert_equal 0.00, basket.total # No items added, so total is 0
  end
end

