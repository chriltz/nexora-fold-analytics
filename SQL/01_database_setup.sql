CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    first_name TEXT,
    last_name TEXT,
    age INTEGER,
    gender TEXT,
    state TEXT,
    region TEXT,
    signup_date DATE
);

CREATE TABLE products (
    product_id TEXT PRIMARY KEY,
    product_name TEXT,
    category TEXT,
    storage TEXT,
    connectivity TEXT,
    color TEXT,
    unit_price REAL
);

CREATE TABLE marketing_campaigns (
    campaign_id INTEGER PRIMARY KEY,
    campaign_name TEXT,
    channel TEXT,
    start_date DATE,
    end_date DATE,
    budget REAL
);

CREATE TABLE orders (
order_id INTEGER PRIMARY KEY,
customer_id INTEGER,
store_id INTEGER,
order_date DATE,
order_channel TEXT,
payment_method TEXT,
order_status TEXT,
campaign_id INTEGER
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    product_id TEXT,
    quantity INTEGER,
    unit_price REAL,
    discount REAL
);

CREATE TABLE stores (
    store_id INTEGER PRIMARY KEY,
    store_name TEXT,
    city TEXT,
    state TEXT,
    region TEXT,
    store_type TEXT
);