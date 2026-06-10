require "test_helper"

class OrderTest < ActiveSupport::TestCase
  def build_order(attrs = {})
    Order.new({
      email: Faker::Internet.unique.email,
      status: "completed",
      items: [ { id: 1, name: "tequila", price: 4000 } ],
      subtotal_cents: 4000,
      tax_cents: 500,
      total_cents: 4500
    }.merge!(attrs))
  end

  test "order is valid with valid params" do
    order = build_order
    assert order.valid?
  end

  test "order is invalid with invalid email" do
    order = build_order(email: "aojdfasdf23908410")
    assert_not order.valid?
  end

  test "order is invalid with no items to purchase" do
    order = build_order(items: [])
    assert_not order.valid?
  end

  test "order is invalid with invalid status" do
    order = build_order(status: "invalid status")
    assert_not order.valid?
  end

  test "order is invalid with invalid subtotal_cents" do
    order = build_order(subtotal_cents: -300)
    assert_not order.valid?
  end

  test "order is invalid with invalid tax_cents" do
    order = build_order(tax_cents: -300)
    assert_not order.valid?
  end

  test "order is invalid with invalid total_cents" do
    order = build_order(total_cents: -300)
    assert_not order.valid?
  end

  test "order total must be sum of tax and subtotal cents" do
    order = build_order
    assert_equal order.total_cents, order.subtotal_cents + order.tax_cents
  end

  test "order is invalid when total is not sum of tax and subtotal cents" do
    order = build_order(tax_cents: 1)
    assert_not_equal order.total_cents, order.subtotal_cents + order.tax_cents
  end
end
