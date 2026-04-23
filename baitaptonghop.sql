create database library_management_db;

use library_management_db;

create table books(
	book_id char(5) primary key,
    book_name varchar(200) not null,
    book_quantity int check(book_quantity >=0 ),
    borrow_price decimal(10,2) default 50000
);

alter table books
add column created_at date not null;

create table borrow_books(
	borrow_id int primary key auto_increment,
    book_id char(5),
    borrow_date timestamp default current_timestamp,
    foreign key(book_id) references books(book_id)
);