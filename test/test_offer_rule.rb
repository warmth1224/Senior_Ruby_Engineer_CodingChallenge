require 'minitest/autorun'
require_relative '../offer_rule'
require_relative '../product'

class TestOfferRule < Minitest::Test
  def setup
    @red_widget = Product.new(code: 'R01', name: 'Red Widget', price: 32.95)
    @green_widget = Product.new(code: 'G01', name: 'Green Widget', price: 24.95)
    @blue_widget = Product.new(code: 'B01', name: 'Blue Widget', price: 7.95)
  end

  def test_red_widget_offer_no_red_widgets
    offer = RedWidgetOffer.new
    basket_items = [@green_widget, @blue_widget]
    assert_equal 0.0, offer.apply(basket_items)
  end

  def test_red_widget_offer_one_red_widget
    offer = RedWidgetOffer.new
    basket_items = [@red_widget, @green_widget]
    assert_equal 0.0, offer.apply(basket_items)
  end

  def test_red_widget_offer_two_red_widgets
    offer = RedWidgetOffer.new
    basket_items = [@red_widget, @red_widget]
    # Second R01 gets 50% off: 32.95 / 2 = 16.475, rounded to 16.48
    assert_equal 16.48, offer.apply(basket_items)
  end

  def test_red_widget_offer_three_red_widgets
    offer = RedWidgetOffer.new
    basket_items = [@red_widget, @red_widget, @red_widget]
    # Only one pair, so one R01 gets 50% off: 16.48
    assert_equal 16.48, offer.apply(basket_items)
  end

  def test_red_widget_offer_four_red_widgets
    offer = RedWidgetOffer.new
    basket_items = [@red_widget, @red_widget, @red_widget, @red_widget]
    # Two pairs, so two R01s get 50% off: 16.48 * 2 = 32.96
    assert_equal 32.96, offer.apply(basket_items)
  end

  def test_red_widget_offer_mixed_basket
    offer = RedWidgetOffer.new
    basket_items = [@red_widget, @green_widget, @red_widget, @blue_widget]
    # Two R01s, one gets 50% off: 16.48
    assert_equal 16.48, offer.apply(basket_items)
  end
end

