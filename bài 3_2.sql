create table sales.customer(
    customer_id serial primary key ,
    first_name varchar(50) not null ,
    last_name varchar(50) not null ,
    email varchar(100) not null unique ,
    phone varchar(20)
);
create table sales.products(
    products_id serial primary key ,
    products_name varchar(100) not null ,
    price numeric(10,2)not null ,
    stock_quantity int not null
);
create table sales.orders(
    order_id serial primary key ,
    customer_id int,
    foreign key (customer_id) references sales.customer(customer_id),
    order_date date not null
);
create table sales.orderItems(
    order_items_id serial primary key ,
    order_id int,
    foreign key (order_id) references sales.orders(order_id),
    products_id int,
    foreign key (products_id) references sales.products(products_id),
    quantity int check ( quantity>=1 )
);