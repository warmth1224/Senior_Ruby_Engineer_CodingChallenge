require 'minitest/autorun'
require_relative '../product_catalog'

class TestProductCatalog < Minitest::Test
  def setup
    product_data = [
      { code: 'R01', name: 'Red Widget', price: 32.95 },
      { code: 'G01', name: 'Green Widget', price: 24.95 }
    ]
    @catalog = ProductCatalog.new(product_data)
  end

  def test_find_existing_product
    product = @catalog.find_product('R01')
    assert_instance_of Product, product
    assert_equal 'R01', product.code
    assert_equal 32.95, product.price
  end

  def test_find_non_existing_product
    product = @catalog.find_product('X01')
    assert_nil product
  end
end

