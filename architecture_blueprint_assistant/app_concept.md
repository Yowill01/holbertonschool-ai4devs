
# Application Concept – StockSync

## Application
StockSync is a cloud-based inventory management API with a web dashboard. It gives online sellers one accurate view of their stock across warehouses and sales channels, and keeps that stock in sync with e-commerce platforms in near real time, so that products are not oversold.

## Core Features
- Product catalog with SKUs, variants and stock levels per warehouse
- Stock movements: receiving, manual adjustments and transfers between warehouses
- Stock reservation when an order is placed, and release when the order is canceled
- Two-way synchronization with e-commerce platforms: stock updates go out, orders come in
- Low-stock alerts and reorder suggestions
- Audit history of every stock change, with who made it and when
- Reports on stock valuation and turnover
- Public REST API with API keys and webhooks for integrations

## Users
- Merchants (store owners): want to avoid overselling and stockouts, and to see the state of their stock at a glance.
- Warehouse staff: want to record receiving and picking quickly, from a phone or a tablet.
- Developers and integrators: want a documented, stable API and webhooks to connect stores and other business systems.
- Platform administrators: manage customer accounts and plans, and monitor the health of the platform.

## Constraints
- Scalability: support about 10,000 merchant accounts and about 500 stock-update requests per second at peak (assumption), scaling horizontally.
- Consistency: stock must never go negative when several orders arrive at the same time, so reservations must be atomic.
- Availability: 99.9% for the API, and a failure of one integration must not stop the rest of the platform.
- Latency: stock reads under 200 ms for 95% of the requests (assumption).
- Compliance: GDPR for any personal data that comes with orders (names, addresses); payment card data is never stored, so it stays outside the scope of PCI-DSS.
- Security: strict isolation between merchants, every request authenticated, and data encrypted in transit and at rest.
- Platforms: responsive web dashboard and public REST API; no native mobile apps in the first version.
- Integrations: third-party platforms can be slow or fail, so calls to them must use retries and idempotent requests.
