require_relative 'product'

class ProductCatalog
  def initialize(product_data)
    @products = product_data.map { |data| Product.new(**data) }.map { |p| [p.code, p] }.to_h
  end

  def find_product(code)
    @products[code]
  end
end

