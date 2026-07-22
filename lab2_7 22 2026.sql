
select FirstName,lastname
from Employees
where Position = 'Sale manager'

select productID
from Products
where ProductName = 'ชาเขียว'

select * from products
where UnitsInStock < 400;

select *
from Products
where CategoryID = 1 And UnitsInStock <=20

select *
from Products
where CategoryID = 1 or UnitsInStock <=20

select * 
from Products
where not Discontinued = 1;

select * 
from Products
where not Discontinued = 1;

select * 
from Products
where  Discontinued <> 1;

select 
	productID,
	ProductName,
	UnitPrice
from Products
where UnitPrice between 10 and 20;

select 
	productID,
	ProductName,
	UnitPrice
from Products
where CategoryID in (1,2,4);

--Using Like to show data that's starts with 'น้ำ'
select 
	productID,
	ProductName,
	UnitPrice
from Products
where ProductName like 'น้ำ%';

--Using Like to show data that's end with 'คำ'
select firstname , lastname from Employees
where lastname like '%คำ'

--Using Like to show data that's has with 'ส้ม'
select Productname,unitprice
from Products
where ProductName like '%ส้ม%'

--Finding null
Insert into Employees
	(FirstName, UserName, Password)
	values ('เตวิช','tevit','1234')
Insert into Employees
	(FirstName,LastName, UserName, Password)
	values ('กานต์','','karn','1234')
select * from Employees
where LastName is null or LastName = ''
 
select title + Firstname + ' '+ lastname as ชื่อนามสกุลพนง
From Employees

select Firstname + ' '+ lastname as ชื่อนามสกุลพนง
From Employees 

Select *  from receipts
where ReceiptDate = '2013/02/10'

Select *  from receipts
where ReceiptDate < '2013/02/10'

Select *  from receipts
where ReceiptDate >= '2013/02/10'

Select *  from receipts
where ReceiptDate between '2013/02/01' and '2013/02/07'

--Using function
Select * from Receipts 
where year(ReceiptDate) = 2013 and Month(ReceiptDate) = 2

Select 
	ProductID,
	ProductName,
	UnitPrice,
	UnitsInstock
from Products
order by ProductName asc

Select 
	ProductID,
	ProductName,
	UnitPrice,
	UnitsInstock
from Products
order by UnitPrice desc

select * from Products
order by CategoryID

select top(3)*
from Products
order by UnitsInstock desc
	