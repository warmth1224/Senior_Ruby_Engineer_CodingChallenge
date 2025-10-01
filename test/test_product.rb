require 'minitest/autorun'
require_relative '../product'

class TestProduct < Minitest::Test
  def test_product_initialization
    product = Product.new(code: 'R01', name: 'Red Widget', price: 32.95)
    assert_equal 'R01', product.code
    assert_equal 'Red Widget', product.name
    assert_equal 32.95, product.price
  end
end

