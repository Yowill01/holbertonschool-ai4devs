# Monolithic Architecture

StockSync is built as a single application that is deployed as one unit and uses one database. The modules below live in the same codebase and call each other directly.

- **Web Dashboard**: Responsive web interface for merchants and warehouse staff.
- **API Clients and Webhook Consumers**: External systems that use the public REST API and receive webhooks.
- **REST API Layer**: Single entry point of the monolith. It validates requests and routes them to the modules.
- **Authentication and API Keys Module**: Manages logins, sessions, API keys and the isolation between merchants.
- **Catalog Module**: Manages products, SKUs, variants and warehouses.
- **Stock Movements Module**: Records receiving, adjustments and transfers, and keeps the stock level of each product.
- **Reservations Module**: Reserves stock when an order is placed and releases it when the order is canceled. It changes stock inside one database transaction, so stock never goes negative.
- **Integrations Sync Module**: Sends stock updates to e-commerce platforms and turns incoming orders into reservations.
- **Alerts and Notifications Module**: Detects low stock and sends alerts and reorder suggestions.
- **Reporting Module**: Builds stock valuation and turnover reports.
- **Audit Module**: Stores the history of every stock change, with who made it and when.
- **Background Jobs Runner**: Runs scheduled and slow work (synchronization, alerts) outside the request cycle, inside the same application.
- **Data Access Layer**: Shared code that all modules use to read and write the database.
- **Relational Database**: Stores all data centrally, with strong consistency for stock.
- **E-commerce Platforms** (external): The online stores that StockSync synchronizes with.
- **Email Provider** (external): Delivers alert emails.

## Characteristics
- **Strengths**: One deployment, simple local development, and atomic transactions across modules, which fits the requirement that stock must never go negative.
- **Limits**: The whole application scales together, a defect in one module can affect the others, and a large codebase becomes harder to change over time.
