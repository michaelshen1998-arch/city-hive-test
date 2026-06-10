class Product
  include Mongoid::Document
  include Mongoid::Timestamps

  field :id, type: String
  field :active, type: Boolean
  field :name, type: String
  field :category, type: String
  field :description, type: String
  field :price_cents, type: Integer
  field :inventory_count, type: Integer

  validates :id, presence: true, uniqueness: true
  validates :active, inclusion: { in: [ true, false ] }
  validates :name, presence: true
  validates :price_cents, numericality: { greater_than: 0 }
  validates :inventory_count, numericality: { greater_than_or_equal_to: 0 }
end
