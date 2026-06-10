require "test_helper"

class CheckoutsControllerTest < ActionDispatch::IntegrationTest
  def setup
    Mongoid.purge!

    product_data = [
      {
        _id: "1",
        active: true,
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

    product_data.each { |data| Product.find_or_create_by!(data) }
  end

  test "quote returns a summary of checkout order when product_ids and quantities are valid" do
    items = [
      { product_id: 1, quantity: 1 },
      { product_id: 2, quantity: 2 },
      { product_id: 3, quantity: 10 }
    ]

    post "/checkouts/quote", params: { items: items }

    assert_response :success

    json = JSON.parse(response.body)

    assert_equal json["items"][0]["total_cents"], 4000
    assert_equal json["items"][1]["total_cents"], 4000
    assert_equal json["items"][2]["total_cents"], 5000
  end

  test "throws an error when building a cart with no items" do
    post "/checkouts/quote", params: { items: [] }

    assert_response :bad_request

    json = JSON.parse(response.body)

    assert_equal json["error"], "Cart is empty"
  end

  test "throws an error when building a cart with items that have invalid product_id" do
    post "/checkouts/quote", params: { items: [ { product_id: "-1" } ] }

    assert_response :bad_request

    json = JSON.parse(response.body)

    assert_equal json["error"], "Product not found"
  end

  test "throws an error when building a cart with items that have invalid quantity" do
    post "/checkouts/quote", params: { items: [ { product_id: "1", quantity: 0 } ] }

    assert_response :bad_request

    json = JSON.parse(response.body)

    assert_equal json["error"], "Invalid quantity"
  end

  test "throws an error when building a cart with items that have insufficient inventory" do
    post "/checkouts/quote", params: { items: [ { product_id: "1", quantity: 1000 } ] }

    assert_response :bad_request

    json = JSON.parse(response.body)

    assert_equal json["error"], "Insufficient inventory"
  end

  test "complete updates product inventory" do
    post "/checkouts/complete", params: { items: [ product_id: "1", quantity: 1 ], email: Faker::Internet.unique.email }
    get "/products/1"

    assert_response :success

    json = JSON.parse(response.body)
    assert_equal json["inventory_count"], 0
  end

  test "complete successfully creates order when product_ids and quantities are valid" do
    post "/checkouts/complete", params: { items: [ product_id: "1", quantity: 1 ], email: Faker::Internet.unique.email }

    assert_response :success

    assert_equal Order.all.count, 1
  end
end
