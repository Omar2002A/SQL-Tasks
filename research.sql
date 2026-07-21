-- task 1
select * from employee;

select firstname from students;

select age from employee;

select firstname as student_name from students;

select * from students;

select salary from employee;

select productname from products;

select email from users;

select customerid, fullname from customers;

-- task 2
select * from students where age = 20;

select * from students where age > 21;

select * from students where age < 22;

select * from students where firstname = 'Ali';

select * from students where firstname like 's%';

select * from students where age between 18 and 25;

select * from students where firstname = 'ali' or firstname = 'omar';

select * from employee where salary > 500;

select * from products where price < 100;

select * from users where age <> 30;

insert into students (studentid, firstname, age)values (7, 'sahar', 22);

insert into employee (employeeid, firstname, age)values (11, 'sahar', 22);

insert into products (productid, productname, price)values (9, 'sahar', 22);

insert into students (studentid, firstname, age)values (8, 'shaher', 22), (9, 'rania', 32), (10, 'rami', 26);

insert into users (userid, username,email, password, role) values (6, 'rania', 'rania@gmail.com', 'Rrr123', 'user');

update students set age = 30 where studentid = 1;

update students set firstname = 'khalil' where studentid = 2;

update students set firstname = 'rahma', age = 24 where studentid = 3;

update employee set salary = 950 where employeeid = 5;

update products set price = 20 where productid = 1;

update users set email = 'xxxx@xxxx.com' where userid = 5;

delete from students where studentid = 1;

delete from students where firstname = 'ali';

delete from employee where employeeid = 10;

delete from products where price < 50;

delete from users where age = 18;

select students.firstname, marks.mark 
from students 
inner join marks 
on students.studentid = marks.studentid;

select students.firstname, marks.mark 
from students 
left join marks 
on students.studentid = marks.studentid;

select students.firstname, marks.mark 
from students 
right join marks 
on students.studentid = marks.studentid;

select students.firstname, marks.mark 
from students 
full join marks 
on students.studentid = marks.studentid;

