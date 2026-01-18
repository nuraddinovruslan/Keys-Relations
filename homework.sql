create database SUPERMARKET;


create table customers (
    id serial primary key,
    name varchar(100) not null,
    email varchar(100) unique not null,
    phone varchar(15),
    created_at timestamp default current_timestamp
);

INSERT INTO customers (name, email, phone) VALUES
('sam Doe',    'sam@gmail.com',    '123-456-7890'),
('Alice Smith', 'alice@gmail.com',   '234-567-8901'),
('Bob Brown',   'bob@gmail.com',     '345-678-9012'),
('Emma Wilson', 'emma@gmail.com',    '456-789-0123'),
('Tom Clark',   'tom@gmail.com',     '567-890-1234');

 create table products (
    id serial primary key,
    name varchar(100) not null,
    price decimal(10, 2) not null,
    created_at timestamp default current_timestamp
    );

INSERT INTO products (name, price) VALUES
('granad',   0.99),
('Banana',  0.59),
('Milk',    1.49),
('Bread',   1.99),
('Cheese',  3.49);


create table orders (
    id serial primary key,
    customer_id integer,
    product_id integer,
    total_amount decimal(10, 2) not null,
    constraint fk_customer foreign key (customer_id) references customers(id) on delete cascade,
    constraint fk_product foreign key (product_id) references products(id) on delete cascade
);

INSERT INTO orders (customer_id, product_id, total_amount) VALUES
(1, 1, 5.00),
(2, 3, 2.98),
(3, 2, 1.18),
(4, 5, 6.98),
(5, 4, 3.98);

--join 
select c.id as customer_id, c.name as customer_name,
 c.phone, o.id as order_id, o.total_amount  from customers c join orders o on c.id = o.customer_id;

--inner join
 select o.id as order_id, c.name as customer, p.name as product,
  o.total_amount from orders o join customers c
   on o.customer_id = c.id join products p on o.product_id = p.id;

--left join
select p.id, p.name, p.price from products p left join orders o on p.id = o.product_id
 where o.id is null;

--full join
 select c.name as customer, o.id as order_id, o.total_amount from customers c full join orders o
  on c.id = o.customer_id; 

  --
  create table students (
    id serial primary key,
    name varchar(100) not null);

  create table courses (
    id serial primary key,
    name varchar(100) not null);


    create table enrollments (
        id serial primary key,
        student_id integer,
        course_id integer,

        constraint fk_student foreign key (student_id) references students(id) on delete cascade,
        constraint fk_course foreign key (course_id) references courses(id) on delete cascade,
        constraint unique_enrollment unique (student_id, course_id)
    );

    insert into students (name) values
    ('John Doe'),
    ('Jane Smith'),
    ('Alice Johnson'); 

    insert into courses (title) values
    ('Mathematics'),
    ('Physics'),
    ('Chemistry');

    insert into enrollments (student_id, course_id) values
    (1, 1),
    (1, 2),
    (2, 2),
    (3, 1),
    (3, 3);

--joins
select s.id as student_id, s.name as student_name, c.name as course_name from students s join enrollments e on s.id = e.student_id
  join courses c on c.id = e.course_id order by s.name;