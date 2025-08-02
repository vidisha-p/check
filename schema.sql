CREATE DATABASE IF NOT EXISTS InvestmentPortfolioDB;
USE InvestmentPortfolioDB;

CREATE TABLE assetType (
    id INT PRIMARY KEY AUTO_INCREMENT,
    assetName VARCHAR(100) NOT NULL
);

CREATE TABLE asset (
    id INT PRIMARY KEY AUTO_INCREMENT,
    assetTypeId INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    symbol VARCHAR(20),
    current_market_price DECIMAL(15,2),
    FOREIGN KEY (assetTypeId) REFERENCES assetType(id)
);

CREATE TABLE PortfolioSnapshot (
    id INT PRIMARY KEY AUTO_INCREMENT,
    date DATE NOT NULL,
    total_portfolio_value DECIMAL(18,2),
    gains DECIMAL(15,2),
    losses DECIMAL(15,2),
    cashAvailable DECIMAL(15,2)
);

CREATE TABLE Transactions (
    tid INT PRIMARY KEY AUTO_INCREMENT,
    assetId INT NOT NULL,
    transactionType ENUM('Buy', 'Sell') NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(15,2) NOT NULL,
    totalValue DECIMAL(18,2) NOT NULL,
    dateOfTransaction DATE NOT NULL,
    createdAt DATETIME,
    portfolioSnapshotId INT NOT NULL,
    gain_or_loss DECIMAL(15,2),
    FOREIGN KEY (assetId) REFERENCES asset(id),
    FOREIGN KEY (portfolioSnapshotId) REFERENCES PortfolioSnapshot(id)
);