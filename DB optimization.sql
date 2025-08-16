-- DB OPTIMIZATION

-- Indexing 

-- Transactions table 
CREATE INDEX idx_transactions_user_id ON transactions(user_id);
CREATE INDEX idx_transactions_stock_id ON transactions(stock_id);

-- Stockprices table
CREATE INDEX idx_stockprices_user_id ON stockprices(user_id);
CREATE INDEX idx_stockprices_stock_id ON stockprices(stock_id);

-- Portfolios table
CREATE INDEX idx_portfolios_user_id ON portfolios(user_id);
CREATE INDEX idx_portfolios_stock_id ON portfolios(stock_id);

-- Composite index Stockprices table for stock_id & time_stamp
CREATE INDEX idx_stockprices_composite ON stockprices(stock_id,time_stamp); --##############################


-- CREATING PARTITIONS

-- Stockprices partitioning

-- Creating parent table
-- Now changed to DEFAULTS which only copies the columns and default values but not the Primary Keys, Foreign Keys, indexes and unique constraints.

CREATE TABLE stockprices_partitioned (
    LIKE stockprices INCLUDING DEFAULTS
) PARTITION BY RANGE (time_stamp);

-- Adding Composite PK
ALTER TABLE stockprices_partitioned
ADD PRIMARY KEY (price_id, time_stamp);

-- Recreating the FK
ALTER TABLE stockprices_partitioned
ADD CONSTRAINT fk_stockprices_stocks
    FOREIGN KEY (stock_id)
    REFERENCES stocks(stock_id);

-- Creating partitions by year for stockprices_partitioned
CREATE TABLE stockprices_2020 PARTITION OF stockprices_partitioned
FOR VALUES FROM ('2020-01-01') TO ('2021-01-01');

CREATE TABLE stockprices_2021 PARTITION OF stockprices_partitioned
FOR VALUES FROM ('2021-01-01') TO ('2022-01-01');

CREATE TABLE stockprices_2022 PARTITION OF stockprices_partitioned
FOR VALUES FROM ('2022-01-01') TO ('2023-01-01');

CREATE TABLE stockprices_2023 PARTITION OF stockprices_partitioned
FOR VALUES FROM ('2023-01-01') TO ('2024-01-01');

CREATE TABLE stockprices_2024 PARTITION OF stockprices_partitioned
FOR VALUES FROM ('2024-01-01') TO ('2025-01-01');

CREATE TABLE stockprices_2025 PARTITION OF stockprices_partitioned
FOR VALUES FROM ('2025-01-01') to ('2026-01-01');


-- Insert into the stockprices_partitioned after partitioning from the stockprices table
INSERT INTO stockprices_partitioned
SELECT * FROM stockprices;

-- Renaming tables stockprices_partitioned table to stockprices and vice versa
ALTER TABLE stockprices RENAME TO stockprices_old;
ALTER TABLE stockprices_partitioned RENAME TO stockprices;


-- Transactions partitioning

-- Creating parent table
-- Now changed to DEFAULTS which only copies the columns and default values but not the Primary Keys, Foreign Keys, indexes and unique constraints.

CREATE TABLE Transactions_partitioned (
    LIKE transactions INCLUDING DEFAULTS
) PARTITION BY RANGE (time_stamp);

-- Adding Composite PK
ALTER TABLE transactions_partitioned
ADD PRIMARY KEY (transaction_id, time_stamp);



-- Recreating the Foreign Keys
ALTER TABLE transactions_partitioned
ADD CONSTRAINT fk_transactions_users 
	FOREIGN KEY (user_id) 
	REFERENCES users(user_id);

ALTER TABLE transactions_partitioned
ADD CONSTRAINT fk_transactions_stocks 
	FOREIGN KEY (stock_id) 
	REFERENCES stocks(stock_id);


-- Creating partitions by quater for transactions_partitioned
CREATE TABLE transactions_2024 PARTITION OF transactions_partitioned
FOR VALUES FROM ('2024-01-01') TO ('2024-04-01');

CREATE TABLE transactions_2024 PARTITION OF transactions_partitioned
FOR VALUES FROM ('2024-04-01') TO ('2022-07-01');

CREATE TABLE transactions_2022 PARTITION OF transactions_partitioned
FOR VALUES FROM ('2024-07-01') TO ('2024-10-01');

CREATE TABLE transactions_2023 PARTITION OF transactions_partitioned
FOR VALUES FROM ('2024-10-01') TO ('2025-01-01');

CREATE TABLE transactions_2024 PARTITION OF transactions_partitioned
FOR VALUES FROM ('2025-01-01') TO ('2025-04-01');

CREATE TABLE transactions_2025 PARTITION OF transactions_partitioned
FOR VALUES FROM ('2025-04-01') to ('2026-07-01');


-- Insert into the transactions_partitioned after partitioning from the transactions table
INSERT INTO transactions_partitioned
SELECT * FROM transactions;

-- Renaming transactions_partitioned table to transactions and vice versa
ALTER TABLE transactions RENAME TO transactions_old;
ALTER TABLE transactions_partitioned RENAME TO transactions;
