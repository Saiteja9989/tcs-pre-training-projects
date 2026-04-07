create table Students (
    StudentID int primary key auto_increment,
    Name varchar(100),
    Email varchar(100),
    JoinDate date
);

create table Books (
    BookID int primary key auto_increment,
    Title varchar(200),
    Author varchar(100),
    Category varchar(50),
    TotalCopies int
);

create table IssuedBooks (
    IssueID int primary key auto_increment,
    StudentID int,
    BookID int,
    IssueDate date,
    ReturnDate date,
    foreign key (StudentID) references Students(StudentID),
    foreign key (BookID) references Books(BookID)
);

insert into Students (Name, Email, JoinDate) values
('Sai Teja', 'kasojusaiteja@gmail.com', '2023-02-15'),
('Rahul', 'kotterahul@gmail.com', '2022-08-10'),
('Sai Krishna', 'saikrishnavuppala@gmail.com', '2021-04-22'),
('Prasad', 'prasad@gmail.com', '2019-11-05'),
('Siddhartha', 'siddhartha@gmail.com', '2020-06-30');

insert into Books (Title, Author, Category, TotalCopies) values
('Wings of Fire', 'APJ Abdul Kalam', 'Biography', 4),
('The Alchemist', 'Paulo Coelho', 'Fiction', 3),
('A Brief History of Time', 'Stephen Hawking', 'Science', 2),
('Rich Dad Poor Dad', 'Robert Kiyosaki', 'Finance', 3),
('Animal Farm', 'George Orwell', 'Fiction', 2),
('Let Us C', 'Yashavant Kanetkar', 'Technology', 3);

insert into IssuedBooks (StudentID, BookID, IssueDate, ReturnDate) values
(1, 2, curdate() - interval 20 day, null),
(2, 3, curdate() - interval 8 day, null),
(3, 1, curdate() - interval 18 day, null),
(4, 4, curdate() - interval 5 day, curdate()),
(5, 2, curdate() - interval 25 day, null),
(1, 5, curdate() - interval 3 day, null),
(2, 6, curdate() - interval 2 day, null),
(3, 5, '2020-05-10', '2020-05-18');

select s.Name, b.Title, ib.IssueDate,
       datediff(curdate(), ib.IssueDate) as DaysOverdue
from IssuedBooks ib
join Students s on ib.StudentID = s.StudentID
join Books b on ib.BookID = b.BookID
where ib.ReturnDate is null
and datediff(curdate(), ib.IssueDate) > 14;

select b.Category, count(*) as TotalBorrows
from IssuedBooks ib
join Books b on ib.BookID = b.BookID
group by b.Category
order by TotalBorrows desc;

delete from Students
where StudentID not in (
    select distinct StudentID
    from IssuedBooks
    where IssueDate >= curdate() - interval 3 year
);
