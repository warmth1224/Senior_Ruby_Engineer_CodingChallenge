# offer_rule.rb

# Base class for offer rules (Strategy Pattern)
class OfferRule
  # Applies the offer to the given basket items and returns the total discount amount.
  # Subclasses must implement this method.
  def apply(basket_items)
    raise NotImplementedError, "Subclasses must implement the apply method"
  end
end

# Concrete implementation for "Buy one red widget, get the second half price"
class RedWidgetOffer < OfferRule
  RED_WIDGET_CODE = 'R01'.freeze

  def apply(basket_items)
    red_widgets = basket_items.select { |item| item.code == RED_WIDGET_CODE }
    discount = 0.0

    # Sort red widgets by price to ensure the discount is applied to the cheapest ones first
    # if there were different prices for the same product code (not the case here, but good practice)
    sorted_red_widgets = red_widgets.sort_by(&:price)

    # Apply discount for every two red widgets
    num_pairs = sorted_red_widgets.count / 2
    num_pairs.times do |i|
      # The second widget in each pair gets half price off
      # The discount is applied to the second Red Widget in each pair (i.e., half price off the second widget).
      discount += (sorted_red_widgets[i * 2 + 1].price / 2.0).round(2) # Round discount to 2 decimal places
    end
    discount
  end
end

