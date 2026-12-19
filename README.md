# SAP ABAP – Purchase Order Management Report

## Project Overview

This project is an SAP ABAP Purchase Order Management Report developed to retrieve and display purchase order information using Open SQL joins and ALV Grid.

The report provides a structured view of purchase order header details, item details, and supplier information.

## Key Features

- Retrieves purchase order data from SAP database tables.
- Uses INNER JOIN across EKKO, EKPO, and LFA1.
- Provides selection filters for Purchase Order Number and Supplier Number.
- Displays 14 fields in an ALV Grid report.
- Implements custom column headings.
- Supports ascending sorting by Purchase Order and Item Number.
- Uses zebra layout for improved readability.
- Optimizes ALV column widths.

## SAP Technologies Used

- SAP ABAP
- SAP S/4HANA
- Open SQL
- Database Joins
- Internal Tables and Structures
- Selection Screens
- ALV Grid using REUSE_ALV_GRID_DISPLAY
- Debugging

## Database Tables

| Table | Description |
|---|---|
| EKKO | Purchasing Document Header |
| EKPO | Purchasing Document Item |
| LFA1 | Vendor Master General Data |

## Report Output Fields

1. Purchase Order
2. Item
3. Supplier Number
4. Supplier Name
5. Company Code
6. PO Date
7. Material
8. Material Description
9. Quantity
10. Unit
11. Net Price
12. Total Item Value
13. Currency
14. Pricing Unit

## Project Structure

```text
SAP-ABAP-Purchase-Order-Report/
├── src/
│   └── ZPO_MANAGEMENT_REPORT.abap
├── screenshots/
└── README.md
```

## Learning Outcomes

- Practical experience with Open SQL INNER JOIN.
- Working with SAP standard database tables.
- Creating selection screens using SELECT-OPTIONS.
- Managing internal tables and work areas.
- Building ALV reports using field catalogs.
- Debugging ABAP programs.

## Execution

1. Open the ABAP program in SAP GUI using SE38.
2. Execute the report.
3. Enter optional Purchase Order and Supplier selection criteria.
4. Execute to display the ALV report.

## Author

SAP ABAP Learner | Portfolio Project 1