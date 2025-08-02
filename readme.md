# 📊 Investment Portfolio DB Schema

This repository contains the SQL schema for the **Investment Portfolio Management System**
---

##  Files

- `schema.sql`: Contains all `CREATE TABLE` statements to build the database schema.

---

##  Database Structure

###  Tables Overview

1. **assetType**  
   Stores asset categories (e.g., Stock, Crypto).

2. **asset**  
   Stores individual asset information (name, symbol, price) with a foreign key to `assetType`.

3. **PortfolioSnapshot**  
   Records periodic snapshots of a user’s portfolio, including total value, gains/losses, and available cash.

4. **Transactions**  
   Logs individual asset transactions (Buy/Sell), with links to `asset` and `PortfolioSnapshot`.

### 🔗 Relationships

- `asset.assetTypeId` → `assetType.id`
- `Transactions.assetId` → `asset.id`
- `Transactions.portfolioSnapshotId` → `PortfolioSnapshot.id`

## Setup Instructions

1. Clone the repository
2. Open `schema.sql` in MySQL Workbench
3. Run the script to create the schema and tables