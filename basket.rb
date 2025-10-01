require_relative 'product_catalog'
require_relative 'delivery_rules_engine'
require_relative 'offer_rules_engine'

class Basket
  def initialize(product_catalog:, delivery_rules_engine:, offer_rules_engine:)
    @product_catalog = product_catalog
    @delivery_rules_engine = delivery_rules_engine
    @offer_rules_engine = offer_rules_engine
    @items = []
  end

  def add(product_code)
    product = @product_catalog.find_product(product_code)
    if product
      @items << product
    else
      puts "Warning: Product with code #{product_code} not found."
    end
  end

  def total
    # Calculate subtotal before offers
    subtotal_before_offers = @items.sum(&:price)

    # Apply offers to get total discount
    total_discount = @offer_rules_engine.calculate_discount(@items)

    # Calculate subtotal after offers
    subtotal_after_offers = subtotal_before_offers - total_discount

    # Calculate delivery cost
    delivery_cost = @delivery_rules_engine.calculate_delivery_cost(subtotal_after_offers)

    # Final total
    final_total = subtotal_after_offers + delivery_cost
    final_total.round(2)
  end
end

