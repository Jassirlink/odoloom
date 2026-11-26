# Database schema

`lib/core/database/garage.drift` defines schema version 1. Drift opens SQLite in the background and enables foreign keys on every connection. On first creation the database seeds the standard expense categories.

| Table | Relationships and responsibilities |
| --- | --- |
| `vehicles` | Parent for vehicle records, scoped budgets, images and recurring templates |
| `entries` | Unified activity header with type, chronological timestamp, optional vehicle and optional source record |
| `odometer_readings` | One reading per eligible activity, including explicit resets |
| `expense_categories` | Built-in and custom categories used by ledger rows and recurring templates |
| `expense_ledger` | A single row per billable entry, referenced by activity ID |
| `fuel_entries` | One refuelling detail row per fuel activity |
| `charging_entries` | One charging detail row per charging activity |
| `service_records`, `service_parts` | Service details with ordered replaced parts |
| `reminders` | Priority, type and repeat interval. Derived reminders point to the related source entry |
| `documents` | Document identity, date and file type metadata |
| `warranties` | Part and purchase details with optional service and document links |
| `attachments` | Relative file references, unique by owner and attachment role |
| `budgets` | One monthly amount per garage or vehicle and currency |
| `recurring_expense_templates` | A reusable expense amount, cadence and next due date |

User-generated IDs are UUIDs. Vehicle deletion cascades to dependent entries, detail rows, images, templates and budgets. A warranty link is cleared when its referenced service or document is removed. The category deletion path protects references. Attachments remain on disk under application-managed storage and are cleaned up separately from database writes.

Currency amounts are integers in their ISO currency minor units. Odometer values and quantities use thousandths of the base unit. Fuel mass in kilograms, fuel volume in litres and charging energy in kWh have separate efficiency calculations. Absolute activity timestamps use UTC epoch milliseconds. Due dates and purchase dates are stored as calendar dates. Date range queries use an inclusive start and exclusive end.

A transaction writes each billable activity and its ledger row. Reporting uses the ledger so each fuel, charge or service cost contributes once. Chronological indexes and type/vehicle/date filters support the history and reminder views. Efficiency calculations group valid intervals between full refills or comparable battery states. Refills with missed records and odometer reset segments break the relevant interval. Aggregate efficiency divides valid distance by consumption and preserves units.

Schema version 1 has no earlier released schema to migrate. Keep a schema fixture for every supported release and introduce an explicit, tested migration before bumping the version. An unsupported upgrade surfaces a startup error and preserves the existing database.
