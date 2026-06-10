Product.find_or_create_by!(
	id: "1",
	active: true,
	name: "zafiro anejo",
	category: "tequila",
	description: "will put a dent in your wallet",
	price_cents: 4000,
	inventory_count: 50
)

Product.find_or_create_by!(
	id: "2",
	active: true,
	name: "dom perignon",
	category: "champagne",
	description: "will put a smaller dent in your wallet",
	price_cents: 2000,
	inventory_count: 1023
)

Product.find_or_create_by!(
	id: "3",
	active: true,
	name: "new amsterdam",
	category: "vodka",
	description: "will make you sad 100% the next day",
	price_cents: 500,
	inventory_count: 1342
)
