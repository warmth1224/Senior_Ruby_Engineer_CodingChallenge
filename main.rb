require_relative 'product'
require_relative 'product_catalog'
require_relative 'delivery_rule'
require_relative 'delivery_rules_engine'
require_relative 'offer_rule'
require_relative 'offer_rules_engine'
require_relative 'basket'

# 1. Define Product Data
PRODUCT_DATA = [
  { code: 'R01', name: 'Red Widget', price: 32.95 },
  { code: 'G01', name: 'Green Widget', price: 24.95 },
  { code: 'B01', name: 'Blue Widget', price: 7.95 }
].freeze

# 2. Define Delivery Tiers
DELIVERY_TIERS = [
  { threshold: 90.00, cost: 0.00 },
  { threshold: 50.00, cost: 2.95 },
  { threshold: 0.00, cost: 4.95 } # Default for anything above 0
].freeze

# 3. Instantiate Product Catalog
product_catalog = ProductCatalog.new(PRODUCT_DATA)

# 4. Instantiate Delivery Rules Engine
delivery_rules = DELIVERY_TIERS.map { |tier| TieredDeliveryRule.new(**tier) }
delivery_rules_engine = DeliveryRulesEngine.new(delivery_rules)

# 5. Instantiate Offer Rules Engine
offers = [RedWidgetOffer.new]
offer_rules_engine = OfferRulesEngine.new(offers)

# 6. Run Example Baskets
puts "\n--- Example Baskets ---"

examples = [
  { products: ['B01', 'G01'], expected_total: 37.85 },
  { products: ['R01', 'R01'], expected_total: 54.37 },
  { products: ['R01', 'G01'], expected_total: 60.85 },
  { products: ['B01', 'B01', 'R01', 'R01', 'R01'], expected_total: 98.27 }
]

examples.each_with_index do |example, index|
  basket = Basket.new(
    product_catalog: product_catalog,
    delivery_rules_engine: delivery_rules_engine,
    offer_rules_engine: offer_rules_engine
  )

  example[:products].each { |code| basket.add(code) }

  calculated_total = basket.total
  puts "Basket #{index + 1}: #{example[:products].join(', ')}"
  puts "  Calculated Total: $#{'%.2f' % calculated_total}"
  puts "  Expected Total:   $#{'%.2f' % example[:expected_total]}"
  puts "  Result: #{(calculated_total == example[:expected_total]) ? 'PASS' : 'FAIL'}"
  puts ""
end

