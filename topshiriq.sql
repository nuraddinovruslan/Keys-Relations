-- create database market;

-- create table users (
--     id serial primary key,
--     username varchar(50) unique not null,
--     email varchar(100) unique not null,
--     password_hash varchar(255) not null,
--     created_at timestamp default current_timestamp
-- );

-- insert into users (username, email, password_hash) values('adham', 'adham@gmail.com', 'hashed_password_123'); 

-- create table products (
--     id serial primary key,
--     title varchar(100) not null,
--     price decimal(10, 2) not null,
--     created_at timestamp default current_timestamp
-- );

-- insert into products (title, price) values('Laptop', 999.99);

-- create table worker (
--     id serial primary key,
--     name varchar(100) not null,
--     position varchar(100) not null,
--     hired_at timestamp default current_timestamp
-- );

-- insert into worker (name, position) values('sarvar', 'sotuvchi');

-- create table orders (
--     id serial primary key,
--     user_id integer references users(id),
--     product_id integer references products(id),
--     quantity integer not null,
--     order_date timestamp default current_timestamp
-- );

-- insert into orders (user_id, product_id, quantity) values(1, 1, 2);
