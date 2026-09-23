--Lab Commit Rollback
--Phurin Reabroi 68040233136

select CustomerID,CompanyName
From Customers
where CustomerID = 'ALFKI'

Select * from Orders
where CustomerID = 'ALFKI'

select SCOPE_IDENTITY()
as NewOrderID

select * from Orders where OrderID = 11078

select * from [Order Details] where OrderID = 11078
--Part 1
--Begin Transaction --
begin tran

insert into Orders
(CustomerID,EmployeeID,OrderDate, RequiredDate,Freight)
Values
('ALFKI',1,GETDATE(),DATEADD(DAY,7,GETDATE()),50.00)

--Product 1
insert into [Order Details]
(OrderID, ProductID,UnitPrice,Quantity,Discount)
select
11078,ProductID,
UnitPrice,2,0

From Products
where ProductID = 1;
--Product 2
insert into [Order Details]
(OrderID, ProductID,UnitPrice,Quantity,Discount)
select
11078,ProductID,
UnitPrice,3,0

From Products
where ProductID = 2;

commit

--End of Transaction

--Check Commit
Select * from Orders
where OrderID = 11078

-------------------------------------------------------------
--Part 2
--Begin Transaction --
begin tran

insert into Orders
(CustomerID,EmployeeID,OrderDate, RequiredDate,Freight)
Values
('ALFKI',1,GETDATE(),DATEADD(DAY,7,GETDATE()),100.00)

--Product 1
insert into [Order Details]
(OrderID, ProductID,UnitPrice,Quantity,Discount)
select
11079,ProductID,
UnitPrice,2,4

From Products
where ProductID = 1;
--Product 2
insert into [Order Details]
(OrderID, ProductID,UnitPrice,Quantity,Discount)
select
11079,ProductID,
UnitPrice,3,1

From Products
where ProductID = 2;

rollback

--End of Transaction

--Check Rollback
Select * from Orders
where OrderID = 11079
