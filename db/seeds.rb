Product.find_or_create_by!(id: "1") do |product|
	product.active = true,
	product.name = "zafiro anejo",
	product.category = "tequila",
	product.description = "will put a dent in your wallet",
	product.price_cents = 4000,
	product.inventory_count = 50
end

Product.find_or_create_by!(id: "2") do |product|
	product.active = true,
	product.name = "dom perignon",
	product.category = "champagne",
	product.description = "will put a smaller dent in your wallet",
	product.price_cents = 2000,
	product.inventory_count = 1023
end

Product.find_or_create_by!(id: "3") do |product|
	product.active = true,
	product.name = "new amsterdam",
	product.category = "vodka",
	product.description = "will make you sad 100% the next day",
	product.price_cents = 500,
	product.inventory_count = 1342
end
