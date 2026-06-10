require "test_helper"

class ProductTest < ActiveSupport::TestCase
  def build_product(attrs = {})
    Product.new({
      id: "1asdf-23r23-sadf2",
      active: true,
      name: "zafiro anejo",
      category: "tequila",
      description: "will knock your socks off",
      price_cents: 4000,
      inventory_count: 1
    }.merge!(attrs))
  end

  test "product is valid with valid params" do
    product = build_product
    assert product.valid?
  end

  test "product is invalid with invalid id" do
    product = build_product(id: nil)
    assert_not product.valid?
  end

  test "product is invalid with duplicate id" do
    product = build_product
    new_product = build_product(id: product.id)
    product.save!

    assert_not new_product.valid?

    product.destroy!
  end

  test "product is invalid with invalid active param" do
    product = build_product(active: "foo")
    assert_not product.valid?
  end

  test "product is invalid with invalid price_cents" do
    product = build_product(price_cents: -300)
    assert_not product.valid?
  end

  test "product is invalid with invalid inventory_count" do
    product = build_product(inventory_count: -1)
    assert_not product.valid?
  end
end
