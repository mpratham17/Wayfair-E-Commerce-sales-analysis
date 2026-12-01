CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    signup_date DATE,
    state VARCHAR(100),
    acquisition_channel VARCHAR(100)
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name VARCHAR(255),
    category VARCHAR(100),
    list_price NUMERIC(12,2),
    unit_cost NUMERIC(12,2)
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date DATE,
    status VARCHAR(50),
    payment_method VARCHAR(100),
    discount_code VARCHAR(100),
    shipping_fee NUMERIC(12,2)
);

CREATE TABLE order_items (
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER,
    unit_price NUMERIC(12,2),
    discount_amount NUMERIC(12,2)
);


