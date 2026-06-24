
CREATE TABLE IF NOT EXISTS roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(20) NOT NULL UNIQUE
      CHECK (role_name IN ("Customer", "Producer"))
);

CREATE TABLE IF NOT EXISTS users (
  user_id SERIAL PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL,
  role_name NOT NULL REFERENCES roles(role_name)

);

CREATE TABLE IF NOT EXISTS movies (
  movie_id SERIAL PRIMARY KEY,
  title VARCHAR(50) NOT NULL,
  description TEXT,
  rental_price DECIMAL(10,2) NOT NULL,
  purcahse_price DECIMAL(10,2) NOT NULL,
  author_id INTEGER NOT NULL REFERENCES users(user_id),
  created_at TIMESTAMP DEFAULT NOW()
  
);

CREATE TABLE IF NOT EXISTS wallets (
  wallet_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  wallet_balance DECIMAL(10,2) DEFAULT 0.00,
  created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS wallet_history (
  history_id SERIAL PRIMARY KEY,
  wallet_id INTEGER NOT NULL REFERENCES wallets(wallet_id),
  transaction_type VARCHAR(20) NOT NULL,
  amount NUMERIC(10,2) NOT NULL,
  balance_before NUMERIC(10,2) NOT NULL,
  balance_after NUMERIC(10,2) NOT NULL,
  reference_id VARCHAR(200) NOT NULL,
  description TEXT,
  transaction_date TIMESTAMP DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS purchases_method (
  purchase_method_id SERIAL PRIMARY KEY,
  mode_of_payment VARCHAR(20) NOT NULL
        CHECK (mode_of_payment IN ('Cash', 'Bank Transfer', 'PayPal', 'Others'))
);

CREATE TABLE IF NOT EXISTS rentals (
  rental_id SERIAL PRIMARY KEY,
  customer_id  INTEGER NOT NULL REFERENCES users(user_id),
  movie_id  INTEGER NOT NULL REFERENCES movies(movie_id),
  rental_date TIMESTAMP DEFAULT NOW(),
  expiry_date TIMESTAMP DEFAULT NOW()
);


CREATE TABLE IF NOT EXISTS purchases (
  purchase_id SERIAL PRIMARY KEY,
  customer_id  INTEGER NOT NULL REFERENCES users(user_id),
  movie_id  INTEGER NOT NULL REFERENCES movies(movie_id),
  purchase_date TIMESTAMP DEFAULT NOW(),
  purchase_method INTEGER NOT NULL REFERENCES purchases_method(purchase_method_id)
);
