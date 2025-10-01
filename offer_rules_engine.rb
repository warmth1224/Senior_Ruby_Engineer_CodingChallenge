require_relative 'offer_rule'

class OfferRulesEngine
  def initialize(offers)
    @offers = offers
  end

  def calculate_discount(basket_items)
    total_discount = 0.0
    @offers.each do |offer|
      total_discount += offer.apply(basket_items)
    end
    total_discount
  end
end

