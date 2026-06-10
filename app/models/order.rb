class Order
  include Mongoid::Document
  include Mongoid::Timestamps

  field :email, type: String
  field :status, type: String
  field :items, type: Array, default: []
  field :subtotal_cents, type: Integer
  field :tax_cents, type: Integer
  field :total_cents, type: Integer

  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :status, presence: true, inclusion: { in: %w[completed standby] }
  validates :items, length: { minimum: 1 }
  validates :subtotal_cents, numericality: { greater_than: 0 }
  validates :tax_cents, numericality: { greater_than: 0 }
  validates :total_cents, numericality: { greater_than: 0 }

  validate :verify_total

  private
  def verify_total
    return if total_cents == subtotal_cents + tax_cents

    errors.add(
      :total,
      "must equal subtotal + tax"
    )
  end
end
