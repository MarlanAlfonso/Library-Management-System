-- Library & Rack
CREATE TABLE Library (id SERIAL PRIMARY KEY, name VARCHAR(100), address TEXT);
CREATE TABLE Rack (rack_number INT PRIMARY KEY, location TEXT);

-- Book Catalog (Metadata)
CREATE TABLE Book (isbn VARCHAR(20) PRIMARY KEY, title VARCHAR(255), subject VARCHAR(100), synopsis TEXT);

-- Physical Items (Linked to Catalog & Rack)
CREATE TABLE BookItem (barcode VARCHAR(50) PRIMARY KEY, isbn VARCHAR(20) REFERENCES Book(isbn), rack_number INT REFERENCES Rack(rack_number), status VARCHAR(20) DEFAULT 'Available');

-- Accounts (Role-based)
CREATE TABLE Account (id SERIAL PRIMARY KEY, name VARCHAR(100), role VARCHAR(20)); -- e.g., 'Librarian', 'Member', 'Guest'
CREATE TABLE LibraryCard (card_number VARCHAR(20) PRIMARY KEY, account_id INT REFERENCES Account(id), is_active BOOLEAN DEFAULT TRUE);

-- Transactions
CREATE TABLE BookLending (lending_id SERIAL PRIMARY KEY, card_number VARCHAR(20) REFERENCES LibraryCard(card_number), barcode VARCHAR(50) REFERENCES BookItem(barcode), due_date DATE, return_date DATE);

-- Notifications
CREATE TABLE Notification (id SERIAL PRIMARY KEY, account_id INT REFERENCES Account(id), content TEXT, type VARCHAR(50));