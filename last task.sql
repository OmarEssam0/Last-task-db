create a table Employees with columns: Id, FirstName, LastName, Salary.
create table employees (
    id int primary key,
    firstname varchar(50),
    lastname varchar(50),
    salary decimal(10,2)
);


1- Create a stored procedure named GetAllEmployees that selects all rows from Employees.
create procedure getallemployees
as
begin
    select *
    from employees;
end;


exec getallemployees;



2- Create a stored procedure GetHighSalaryEmployees with one input parameter @MinSalary which Select all employees with Salary > @MinSalary
create procedure gethighsalaryemployees
    @minsalary decimal(10,2)
as
begin
    select *
    from employees
    where salary > @minsalary;
end;


exec gethighsalaryemployees 5000;



3- Create AddEmployee SP with @FirstName, @LastName, @Salary which Insert a new row into Employees. 
create procedure addemployee
    @firstname varchar(50),
    @lastname varchar(50),
    @salary decimal(10,2)
as
begin
    insert into employees (firstname, lastname, salary)
    values (@firstname, @lastname, @salary);
end;


exec addemployee 'omar', 'essam', 10000;


part 2 :
Create a table EmployeeLog(Id, EmployeeId, Action, ActionDate).
create table employeelog (
    id int primary key,
    employeeid int,
    action varchar(50),
    actiondate datetime
);





create AFTER INSERT Trigger which Automatically log when a new employee is added. 
create trigger trg_after_insert_employee
on employees
after insert
as
begin
    insert into employeelog (employeeid, action, actiondate)
    select id, 'insert', getdate()
    from inserted;
end; 