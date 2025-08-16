-- Creating tables for users, stocks, stockprices, transactions and portfolio data

/* 1. Users Table
- This table stores information about users who interact with the financial platform.
- Purpose: This table holds core information about users, which is referenced in the 
Transactions and Portfolios tables to track user activity and holdings. */
CREATE TABLE users(
	user_id SERIAL PRIMARY KEY, -- A unique identifier for each user, auto-incremented.
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	email VARCHAR(100) NOT NULL UNIQUE, -- Ensuring their is no duplicates
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

/* 2. Stocks Table
- This table contains metadata about stocks available for trading and analysis.
- Purpose: This table provides essential information about stocks, which is referenced 
in the StockPrices, Transactions, and Portfolios tables to track stock prices, trades, and holdings. */
CREATE TABLE stocks(
	stock_id SERIAL PRIMARY KEY,  -- SERIAL & INT for FKs......
	symbol VARCHAR(10) NOT NULL UNIQUE,
	company_name VARCHAR(100) NOT NULL,
	sector VARCHAR(50),
	listed_on DATE
);
 
/* 3. StockPrices Table
- This table stores historical stock price data for analysis and reporting.
- Purpose: This table tracks historical stock prices, enabling time-series analysis and reporting 
for clients. */
CREATE TABLE stockprices(
	price_id SERIAL PRIMARY KEY,
	stock_id INT,
	price DECIMAL(10, 2) NOT NULL,
	time_stamp TIMESTAMP NOT NULL,
	FOREIGN KEY (stock_id) REFERENCES stocks(stock_id)
);
 
/* - 4. Transactions Table
- This table records financial transactions made by users on the platform.
- Purpose: This table tracks all financial transactions, enabling analysis of trading activity 
and user behavior. */
CREATE TABLE transactions(
	transaction_id SERIAL PRIMARY KEY,
	user_id INT,
	stock_id INT, 
	transaction_type VARCHAR(10) NOT NULL,
	quantity INT NOT NULL,
	price DECIMAL(10, 2) NOT NULL,
	timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	FOREIGN KEY (user_id) REFERENCES users(user_id),
	FOREIGN KEY (stock_id) REFERENCES stocks(stock_id)
);

-- 5. Portfolios Table
-- This table stores information about user stock portfolios.
-- Purpose: This table tracks user stock holdings, enabling portfolio analysis and performance reporting.
CREATE TABLE portfolios(
	portfolio_id SERIAL PRIMARY KEY,
	user_id INT,
	stock_id INT,
	quantity INT NOT NULL,
	average_price DECIMAL(10, 2) NOT NULL,
	FOREIGN KEY (user_id) REFERENCES users(user_id),
	FOREIGN KEY (stock_id) REFERENCES stocks(stock_id)
);



