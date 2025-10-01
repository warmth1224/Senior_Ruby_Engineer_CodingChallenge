# Piktochart Senior Full-Stack Ruby on Rails Developer Coding Challenge Solution

This project provides a Ruby implementation of a basket system for Acme Widget Co, fulfilling the requirements outlined in the coding challenge. The solution emphasizes **good separation/encapsulation of concerns**, **small accurate interfaces/classes**, **dependency injection**, and the **strategy pattern** for extensible code.

## Project Structure

```
piktochart_challenge/
├── basket.rb
├── delivery_rule.rb
├── delivery_rules_engine.rb
├── main.rb
├── offer_rule.rb
├── offer_rules_engine.rb
├── product.rb
├── product_catalog.rb
└── test/
    ├── test_basket.rb
    ├── test_delivery_rule.rb
    ├── test_delivery_rules_engine.rb
    ├── test_offer_rule.rb
    ├── test_offer_rules_engine.rb
    ├── test_product.rb
    └── test_product_catalog.rb
```

## Design Principles and Implementation Details

### 1. Separation / Encapsulation of Concerns
Each core component of the system (Product, Product Catalog, Delivery Rules, Offer Rules, and the Basket itself) is encapsulated within its own class. This ensures that each class has a single responsibility and changes to one part of the system have minimal impact on others.

### 2. Small Accurate Interfaces / Classes
Classes are designed to be small and focused. For example:
*   `Product`: Simple data structure for product details.
*   `ProductCatalog`: Solely responsible for managing and retrieving products.
*   `DeliveryRule` and `OfferRule` (and their concrete implementations): Define clear interfaces for how rules should behave.
*   `Basket`: Orchestrates the interaction between these components without knowing their internal implementation details.

### 3. Dependency Injection
The `Basket` class is initialized with instances of `ProductCatalog`, `DeliveryRulesEngine`, and `OfferRulesEngine`. This approach, known as **dependency injection**, makes the `Basket` class highly flexible and testable. It doesn't create its dependencies but receives them, allowing different implementations of rules or catalogs to be swapped in easily.

### 4. Strategy Pattern / Extensible Code
Both delivery rules and offer rules are implemented using the **Strategy Pattern**:
*   `DeliveryRule` (abstract base class) and `TieredDeliveryRule` (concrete strategy): New delivery tiers can be added by creating new `TieredDeliveryRule` instances without modifying the `DeliveryRulesEngine`.
*   `OfferRule` (abstract base class) and `RedWidgetOffer` (concrete strategy): New offers can be introduced by creating new classes that inherit from `OfferRule` and implement the `apply` method. The `OfferRulesEngine` can then be initialized with these new offer strategies.

This design makes the system highly extensible, allowing new rules and offers to be added with minimal code changes.

### 5. Source Control, Conventional / Meaningful Commits and Essential Comments
(This aspect is demonstrated through the commit history and comments within the code, which are not directly visible in this README but are part of the overall submission.)

## How to Run

### Prerequisites
*   Ruby (version 2.7 or higher recommended)

### Running the Example
1.  Navigate to the `piktochart_challenge` directory:
    ```bash
    cd piktochart_challenge
    ```
2.  Execute the `main.rb` file:
    ```bash
    ruby main.rb
    ```
    This will run the predefined example baskets and print their calculated totals, along with a PASS/FAIL status against the expected totals.

### Running Tests
1.  Navigate to the `piktochart_challenge` directory.
2.  Execute the test files using Minitest:
    ```bash
    ruby -I. test/test_*.rb
    ```
    This will run all unit tests and report their status.

## Classes Overview

### `Product`
*   **Attributes**: `code`, `name`, `price`
*   **Purpose**: Represents a single product.

### `ProductCatalog`
*   **Dependencies**: `Product`
*   **Purpose**: Manages a collection of products and provides a lookup mechanism by product code.

### `DeliveryRule` (Abstract)
*   **Purpose**: Defines the interface for delivery cost calculation strategies.

### `TieredDeliveryRule`
*   **Inherits**: `DeliveryRule`
*   **Attributes**: `threshold`, `cost`
*   **Purpose**: A concrete strategy for calculating delivery cost based on basket subtotal falling within a certain threshold.

### `DeliveryRulesEngine`
*   **Dependencies**: `DeliveryRule` implementations
*   **Purpose**: Applies a collection of `DeliveryRule` strategies to determine the final delivery cost.

### `OfferRule` (Abstract)
*   **Purpose**: Defines the interface for special offer application strategies.

### `RedWidgetOffer`
*   **Inherits**: `OfferRule`
*   **Purpose**: A concrete strategy for the "Buy one red widget, get the second half price" offer.

### `OfferRulesEngine`
*   **Dependencies**: `OfferRule` implementations
*   **Purpose**: Applies a collection of `OfferRule` strategies to calculate the total discount from offers.

### `Basket`
*   **Dependencies**: `ProductCatalog`, `DeliveryRulesEngine`, `OfferRulesEngine`
*   **Purpose**: The main class that aggregates products, applies offers, and calculates the final total including delivery charges.

## Future Improvements / Considerations
*   **More sophisticated offer rules**: The current `RedWidgetOffer` is specific. A more generic offer system might involve rule chaining or more complex condition evaluation.
*   **Currency handling**: For a real-world application, using a dedicated money gem (e.g., `money-rails`) would be beneficial for precise currency calculations and avoiding floating-point inaccuracies.
*   **Error handling**: More robust error handling for cases like non-existent product codes or invalid rule configurations.
*   **Configuration**: Externalizing product data, delivery tiers, and offer configurations into YAML or JSON files for easier management.
*   **Performance**: For very large baskets or many rules, optimizing rule application could be considered.

This solution provides a solid foundation demonstrating key software engineering principles as requested in the challenge. 
