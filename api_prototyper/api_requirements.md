# API Requirements – StockSync Inventory API

## Domain
E-commerce inventory management. The API lets online sellers manage their products, keep an accurate stock level, reserve stock when an order is placed, and find the products that need to be restocked.

## Target Users
- Developers and integrators: connect online stores and other business systems to the inventory through the API
- Warehouse staff (through a client app): record received stock and stock adjustments
- Analysts: query stock levels and generate low-stock and valuation reports
- Administrators: manage access and monitor the use of the API

## Core Operations
- **Authenticate**: `POST /v1/auth/token` returns a JWT for valid credentials
- **Create product**: `POST /v1/products`
- **Get product by ID**: `GET /v1/products/{id}`
- **Search and list products**: `GET /v1/products` with filters (name, category, low stock) and pagination
- **Update product**: `PATCH /v1/products/{id}`
- **Archive product**: `DELETE /v1/products/{id}` (the product is archived, not erased, to keep its history)
- **Adjust stock**: `POST /v1/products/{id}/stock-adjustments` to add or remove units, with a reason
- **Get stock movement history**: `GET /v1/products/{id}/stock-movements`
- **Reserve stock**: `POST /v1/reservations` for an order
- **Release a reservation**: `DELETE /v1/reservations/{id}` returns the reserved units to the available stock
- **List low-stock products**: `GET /v1/reports/low-stock`
- **Get stock valuation report**: `GET /v1/reports/stock-valuation`

## Data Rules
- SKU is required, unique, 3 to 40 characters, and only letters, digits and hyphens
- Product name is required and has 1 to 120 characters
- Price must be greater than 0 and have at most 2 decimals
- Stock quantity is an integer greater than or equal to 0, and it can never become negative
- A stock adjustment must be a non-zero integer and must include a reason (for example `received`, `damaged`, `correction`)
- A reservation quantity must be greater than 0 and not greater than the available stock
- Reserved units are subtracted from the available stock, and releasing a reservation adds them back exactly once
- Low-stock threshold is an integer greater than or equal to 0
- Pagination: `limit` between 1 and 100 (default 20), and `offset` greater than or equal to 0
- Invalid input returns `400`, a duplicate SKU returns `409`, and a missing resource returns `404`

## Non-Functional
- Response time under 200 ms for 95% of read requests (assumption)
- JWT authentication required on every endpoint except `POST /v1/auth/token`
- Rate limit of 100 requests per minute per user (assumption); the API returns `429` with a `Retry-After` header when it is exceeded
- All traffic over HTTPS, and all requests and responses in JSON
- Consistent error format: `{"error": {"code": "...", "message": "..."}}`
- The API is versioned in the URL (`/v1`) so that changes do not break existing clients
- Creating a reservation is idempotent when the client sends an `Idempotency-Key` header, so a retry does not reserve the stock twice
