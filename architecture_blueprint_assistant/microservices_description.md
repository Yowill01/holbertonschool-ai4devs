# Microservices Architecture

StockSync is split into independent services. Each service owns its data and is deployed on its own. Services answer requests through the API Gateway, and they share changes through an event bus.

- **API Gateway**: Single entry point. It authenticates requests with the Identity Service, applies rate limits and routes each request to the right service.
- **Identity Service**: Manages accounts, logins and API keys, and enforces the isolation between merchants.
- **Catalog Service**: Manages products, SKUs, variants and warehouses, and publishes an event when the catalog changes.
- **Inventory Service**: Owns stock levels, stock movements (receiving, adjustments, transfers) and reservations. It publishes an event for every stock change.
- **Integration Sync Service**: Talks to the e-commerce platforms. It sends stock updates out, turns incoming orders into reservation requests to the Inventory Service, and retries failed calls.
- **Alerts Service**: Listens to stock events, detects low stock and sends alerts and reorder suggestions by email.
- **Reporting Service**: Builds stock valuation and turnover reports from the events it receives, in its own database.
- **Audit Service**: Stores an append-only history of every stock change, built from the events.
- **Event Bus**: Message broker that delivers events from the publishers to the subscribers. It lets services work without calling each other directly.
- **Database per Service**: Each service has its own database (Identity DB, Catalog DB, Inventory DB, Sync DB, Alerts DB, Reporting DB, Audit DB) and no other service reads it directly.
- **Web Dashboard and API Clients** (external): The users of the system, who always enter through the API Gateway.
- **E-commerce Platforms and Email Provider** (external): Third-party systems used by the Integration Sync Service and the Alerts Service.

## Interactions
- **Synchronous calls**: The gateway calls the services that answer a user request. The Integration Sync Service calls the Inventory Service to reserve or release stock, because the answer is needed right away.
- **Asynchronous events**: The Catalog and Inventory services publish events on the event bus. Alerts, Reporting, Audit and Sync consume them, so these four can be slow or down without blocking the stock operations.

## Design Decisions
- **Reservations live in the Inventory Service** and are not a separate service. Reserving stock must be atomic so that stock never goes negative, and that is only simple when stock and reservations share one database transaction.
- **Reports, alerts and audit are eventually consistent.** They can lag a few seconds behind the stock, which is acceptable for them.
- **A failure of one integration stays isolated**, because the Integration Sync Service retries on its own and the other services do not depend on it.

## Characteristics
- **Strengths**: Each service scales and is deployed independently, a failure stays inside one service, and teams can work in parallel.
- **Limits**: More operational work (many deployments, monitoring, tracing), no transactions across services, and events can arrive late or twice, so consumers must be idempotent.
