interface ProductResponse {
	id: string,
	name: string,
	category: string | null,
	description: string | null,
	price_cents: number,
	inventory_count: number
};

interface CheckoutProductResponse {
	product_id: string,
	name: string,
	quantity: number,
	unit_price_cents: number,
	total_cents: number
}

interface CheckoutQuoteResponse {
	items: CheckoutProductResponse[],
	subtotal_cents: number,
	tax_cents: number,
	total_cents: number
};

interface CheckoutCompleteResponse {
	order_id: string,
	total_cents: number
};

const BASE_URL = "http://localhost:3000";

async function request(path: string, params = {}) {
	const requestInfo = Object.keys(params).length ? {
		method: "POST",
		headers: {
      "Content-Type": "application/json"
    },
		body: JSON.stringify(params)
	} : {}
	const response = await fetch(`${BASE_URL}/${path}`, requestInfo);

	if (response.status !== 200) {
		console.error(`Expected status code 200 but got ${response.status} instead for resource: ${path}`);
		process.exit(1);
	};

	const data = await response.json();
	return data;
};


// helper function to match checkout quote api response shape
function isQuote(value: unknown) : Boolean {
	if (typeof value !== "object" || value === null) {
		return false;
	};

	// match against CheckoutQuoteResponse shape
	return value.items?.every(isCheckoutProduct) &&
		typeof value.subtotal_cents === "number" &&
		typeof value.tax_cents === "number" &&
		typeof value.total_cents === "number"
};


// helper function to match checkout complete api response shape
function isComplete(value: unknown) : Boolean {
	if (typeof value !== "object" || value === null) {
		return false;
	};

	// match against CheckoutCompleteResponse shape
	return typeof value.order_id === "string" && typeof value.total_cents === "number";
}


// helper function to match product api response shape
function isCheckoutProduct(value: unknown) : Boolean {
	if (typeof value !== "object" || value === null) {
		return false;
	};

	// check if shape of response is a match
	return typeof value.product_id === "string" &&
		typeof value.name === "string" &&
		typeof value.unit_price_cents === "number" &&
		typeof value.quantity === "number" &&
		typeof value.total_cents === "number";
};


// helper function to match product api response shape
function isProduct(value: unknown) : Boolean {
	if (typeof value !== "object" || value === null) {
		return false;
	};

	// check if shape of response is a match
	return typeof value.id === "string" &&
		typeof value.name === "string" &&
		typeof value.category === "string" || typeof value.category === null &&
		typeof value.description === "string" || typeof value.description === null &&
		typeof value.price_cents === "number" &&
		typeof value.inventory_count === "number";
};


// tests products controller show method, i.e. GET /products/:id
async function verifyProductShow(id: string) {
	const data: ProductResponse = await request(`/products/${id}`);
	
	console.log(data);

	if (!isProduct(data)) {
		console.error(`${JSON.stringify(data)} does not match ProductResponse interface`);
		process.exit(1);
	};
};

// tests products controller index method, i.e. GET /products
async function verifyProductIndex() {
	const data: ProductResponse[] = (await request("/products")).products;

	console.log(data);

	for (const product of (data || [null])) {
		if (!isProduct(product)) {
			console.error(`${JSON.stringify(product)} does not match ProductResponse interface`);
			process.exit(1);
		};
	};
};


// tests checkouts controller quote method, i.e. POST /checkouts/quote
async function verifyCheckoutQuote() {
	const params = {
		email: "foo@bar.com",
		items: [
		{ "product_id": "2", "quantity": 2 },
		{ "product_id": "3", "quantity": 7 }
		]
	};
	const data: CheckoutQuoteResponse = await request("/checkouts/quote", params);
	
	if (!isQuote(data)) {
		console.error(`${JSON.stringify(data)} does not match CheckoutQuoteResponse interface`);
		process.exit(1);
	};
	console.log(data);
};

// tests checkouts controller complete method, i.e. POST/checkouts/complete
async function verifyCheckoutComplete() {
	const params = {
		email: "foo@bar.com",
		items: [
		{ "product_id": "2", "quantity": 2 },
		{ "product_id": "3", "quantity": 7 }
		]
	};
	const response = await fetch(`${BASE_URL}/checkouts/complete`, {
		method: "POST",
		headers: {
      "Content-Type": "application/json"
    },
		body: JSON.stringify(params)
	});

	if (response.status !== 201) {
		console.error("Unable to complete order, please make sure order is valid");
		process.exit(1);
	};

	const data = await response.json();
	if (!isComplete(data)) {
		console.error("response shape does not match CheckoutCompleteResponse interface");
		process.exit(1);
	};
	console.log(data);

};


async function main() {
	await verifyProductShow("1");
	await verifyProductIndex();
	await verifyCheckoutQuote();
	await verifyCheckoutComplete();

	console.log("verify script ran successfully");
	process.exit(0);
}

main();
