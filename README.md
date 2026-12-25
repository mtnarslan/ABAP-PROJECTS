# Travel Budget Review Manager

**SAP ABAP Cloud | ABAP SQL | CDS View Entities | Backend Development**

## Overview

The **Travel Budget Review Manager** is a backend development project built with SAP ABAP Cloud concepts.

The project simulates a business scenario in which a finance team reviews existing travel requests and evaluates them against predefined budget limits.

Travel data is provided by SAP's Flight Reference Scenario (`/DMO/`), while the application maintains its own custom persistence for financial reviews.

The solution combines custom business data with existing SAP travel, customer, and agency information to provide detailed budget assessments and aggregated financial summaries.

The main objective is to demonstrate how modern ABAP SQL and CDS capabilities can be combined to build a structured, maintainable backend application.

---

## Business Scenario

A finance department needs to evaluate travel requests before making approval decisions.

For each review, the application stores:

- A unique technical identifier (UUID)
- A business-facing Review Number
- The related Travel ID
- A financial Budget Limit
- Currency information
- Review Status
- Reviewer Notes
- Administrative fields

The application then compares the actual travel price with the assigned budget limit.

Each review receives one of three calculated budget assessments:

| Condition | Assessment |
|---|---|
| Travel Price < Budget Limit | WITHIN_BUDGET |
| Travel Price = Budget Limit | AT_LIMIT |
| Travel Price > Budget Limit | OVER_BUDGET |

No currency conversion is performed. The review currency must match the currency of the related travel.

---

## Key Features

- Custom database persistence for travel budget reviews.
- UUID-based technical key design.
- Business-facing Review Numbers.
- Integration with SAP `/DMO/` travel data.
- CDS-based joins and associations.
- Customer and Agency information through CDS associations and path expressions.
- Calculated budget assessment using CDS `CASE`.
- Status-based filtering.
- Over-budget filtering performed at CDS level.
- Financial aggregation using `COUNT`, `SUM`, `MIN`, `MAX`, `GROUP BY`, and `HAVING`.
- Currency-safe aggregation.
- Controlled database modifications using ABAP SQL.
- Verification of database changes using `sy-dbcnt`.
- Separation of database operations, data access, and output responsibilities.

---

## Technical Architecture

The project follows a layered backend architecture.

### Read Architecture

```text
          Runner
            |
            v
          Reader
            |
            v
      Detail CDS View
            |
            v
   Custom Review Table
            |
            +------ /DMO/TRAVEL
            |
            +------ Customer Association
            |
            +------ Agency Association
```

### Aggregate Read Architecture

```text
          Runner
            |
            v
          Reader
            |
            v
       Summary CDS
            |
            v
   Aggregated Review Data
```

### Controlled Write Architecture

```text
    SQL Lifecycle Class
            |
            v
         ABAP SQL
            |
            v
   Custom Review Table
```

The Runner does not directly access database tables. Normal read operations are handled by the Reader through CDS entities.

Database write operations are isolated in a dedicated SQL lifecycle class.

---

## SAP Technologies & Concepts

| Technology | Application in this Project |
|---|---|
| ABAP Cloud | Modern backend development |
| ABAP SQL | Database operations and data retrieval |
| CDS View Entities | Data modeling and business logic |
| INNER JOIN | Connecting Review and Travel data |
| CDS Associations | Customer and Agency relationships |
| Path Expressions | Accessing descriptive business information |
| CASE Expressions | Budget assessment |
| Aggregation | Financial summaries |
| GROUP BY / HAVING | Grouping and filtering aggregated results |
| Domains & Data Elements | Reusable business data definitions |
| UUID | Technical key management |
| `sy-dbcnt` | Verification of affected database rows |
| `IF_OO_ADT_CLASSRUN` | Executing and testing the application in ADT |

---

## Project Objects

The following repository objects form the main solution:

| Object | Purpose |
|---|---|
| `ZDM_TRVSTAT_MA` | Review Status Domain |
| `ZDE_TRVSTAT_MA` | Review Status Data Element |
| `ZTRVREV_MA` | Custom Review Database Table |
| `ZI_TRAVEL_REVIEW_MA` | Review Detail CDS View Entity |
| `ZI_TRAVEL_REVIEW_SUM_MA` | Review Summary CDS View Entity |
| `ZCL_TRVREV_SQL_MA` | SQL Lifecycle and Persistence Operations |
| `ZCL_TRVREV_READER_MA` | CDS-based Data Access |
| `ZCL_TRVREV_RUNNER_MA` | Application Runner and Console Output |

---

## Example Output

### Travel Review Details

```text
Review Number:      91000001
Travel ID:          00000123
Customer:           Jane Smith
Agency:             Best Travel Agency
Begin Date:         2026-08-10
End Date:           2026-08-18
Travel Total Price: 1250.00 USD
Budget Limit:       1500.00 USD
Assessment:         WITHIN_BUDGET
Review Status:      R
```

### Financial Summary

```text
Status:               R
Currency:             EUR
Review Count:         2
Total Budget Limit:   2600.00 USD
Total Travel Value:   2250.00 USD
Lowest Budget Limit:  1100.00 USD
Highest Budget Limit: 1500.00 USD
```

*The values above are illustrative examples.*

---

## Testing & Data Integrity

The project includes acceptance tests covering the main business and technical requirements.

| Test | Description |
|---|---|
| Test 1 | Verify review detail results and related Travel, Customer, and Agency information |
| Test 2 | Filter reviews by status |
| Test 3 | Return only Over-Budget reviews |
| Test 4 | Verify aggregate results by Status and Currency |
| Test 5 | Verify that an unknown Travel ID does not create a Review |

Database modifications are also checked for data integrity.

The SQL lifecycle includes:

- Selective cleanup of reserved test records.
- Generation of fresh UUIDs.
- Travel existence validation.
- Currency consistency validation.
- Controlled INSERT, UPDATE, and DELETE operations.
- Verification of affected row counts using `sy-dbcnt`.
- Verification of the remaining records after modifications.

Expected and actual test results should be documented together with relevant console output.

---

## How to Build This Project

This project can also be used as a practical learning exercise for developers studying SAP ABAP Cloud.

### Prerequisites

- SAP ABAP Cloud development environment or compatible SAP ABAP Practice System.
- Eclipse IDE with ABAP Development Tools (ADT).
- Access to the SAP Flight Reference Scenario (`/DMO/`).
- Basic knowledge of ABAP Objects and ABAP SQL.
- Basic understanding of CDS View Entities.

### Recommended Development Steps

1. Inspect existing `/DMO/TRAVEL` data and select valid Travel records.
2. Create the Review Status Domain and Data Element.
3. Create the custom persistence table.
4. Implement the Detail CDS View Entity.
5. Add Customer and Agency associations.
6. Implement the CDS budget assessment using `CASE`.
7. Create the Summary CDS View Entity.
8. Implement the SQL lifecycle class.
9. Build the Reader class.
10. Build the Runner class.
11. Execute the acceptance tests.
12. Document the results and clean up test records.

**Important:** Use actual Travel IDs from your own Practice System. Do not assume that example IDs or test data are identical across SAP systems.

---

## Key Design Decisions

### Why UUID instead of Review Number as the technical key?

The UUID provides a stable technical identity, while the Review Number is a readable business identifier.

This separation allows database modifications to target individual records safely.

### Why use CDS for budget assessment?

The budget comparison belongs to the data model. Calculating it in CDS avoids duplicating the same business logic in ABAP consumers.

### Why use a Reader and Runner?

The Reader encapsulates data access, while the Runner is responsible for executing the application and presenting its results.

This separation improves maintainability and keeps direct database access out of the application runner.

### Why include CurrencyCode in the aggregate key?

Financial values must not be added together across different currencies.

Grouping by Status and Currency ensures that each aggregate result represents a consistent monetary unit.

---

## Project Scope

This project focuses on backend development concepts covered through ABAP SQL, CDS, and the introductory ABAP Cloud learning modules.

It does **not** implement a RAP Business Object, Behavior Definition, OData Service, or Fiori/UI5 application. These belong to subsequent development stages.

The project provides a foundation for understanding how custom persistence and CDS-based data models can later become part of a RAP-based business application.

---

## Learning Objectives

Through this project, I worked on connecting individual SAP backend development concepts into one coherent application.

My focus was not only on writing ABAP code, but also on understanding:

- Data modeling and persistence design.
- Separation of technical and business identifiers.
- Modern CDS-based data access.
- Code Pushdown and database-side calculations.
- Currency-aware financial aggregation.
- Safe database modifications.
- Layered backend architecture.
- Testing and data integrity.

**This project is part of my practical learning journey toward becoming an SAP ABAP Cloud Developer.**

---

## Author

Developed as a hands-on SAP ABAP Cloud learning project.

**Focus:** SAP ABAP Cloud | ABAP SQL | CDS | Backend Development

Feedback, suggestions, and discussions about the implementation are welcome.
