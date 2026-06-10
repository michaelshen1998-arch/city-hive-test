require "test_helper"

class ProductsControllerTest < ActionDispatch::IntegrationTest
  def setup
    Mongoid.purge!

    product_data = [
      {
        _id: "1",
        active: false,
        name: "zafiro anejo",
        category: "tequila",
        description: "will put a dent in your wallet",
        price_cents: 4000,
        inventory_count: 1
      },
      {
        _id: "2",
        active: true,
        name: "dom perignon",
        category: "champagne",
        description: "will put a smaller dent in your wallet",
        price_cents: 2000,
        inventory_count: 3
      },
      {
        _id: "3",
        active: true,
        name: "new amsterdam",
        category: "vodka",
        description: "will make you sad 100% the next day",
        price_cents: 500,
        inventory_count: 12
      }
    ]

    product_data.each { |data| Product.create!(data) }
  end

  test "index returns all active products" do
    get "/products"

    assert_response :success

    json = JSON.parse(response.body)

    assert_equal json["products"].length, Product.where(active: true).count
  end

  test "index filters by category if specified" do
    get "/products", params: { category: "champagne" }
    assert_response :success

    json = JSON.parse(response.body)
    assert_equal json["products"][0]["category"], "champagne"
  end

  test "show returns active product" do
    get "/products/2"

    assert_response :success

    json = JSON.parse(response.body)

    assert_equal json["name"], "dom perignon"
    assert_equal json["description"], "will put a smaller dent in your wallet"
    assert_equal json["price_cents"], 2000
    assert_equal json["inventory_count"], 3
  end

  test "show does not return inactive product" do
    get "/products/1"

    assert_response :not_found
  end
end
