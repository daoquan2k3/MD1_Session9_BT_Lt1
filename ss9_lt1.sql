create table ss9_lt1.orders (
    order_id serial primary key ,
    customer_id int,
    order_date date,
    total_amount numeric
);

--1

create index idx_order_cus_id on ss9_lt1.orders using btree (customer_id);

--2
select * from ss9_lt1.orders where customer_id = 1;

explain analyse select * from ss9_lt1.orders where customer_id = 1;