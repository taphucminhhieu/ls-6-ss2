create database my_libraly;
use my_libraly;

create table book(
	books_id char(5) primary key ,
    book_name varchar(200) not null,
    numbers int check( numbers > 0 ),
    rent decimal(10,2) default'5000',
    books_date date default (current_timestamp())
);

create table borrow_book(
	borrow_book_id int primary key auto_increment ,
    books_id char(5) ,
    dates datetime default (current_timestamp()) ,
    foreign key(books_id)references book(books_id)
);
