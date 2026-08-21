select TitleOfCourtesy,FirstName,LastName from Employees
where City = 'London'
order by FirstName asc

select * from Products
where UnitsInStock < 30
order by UnitsInStock desc

select * from Customers
where Country IN ('Sweden', 'Germany', 'France', 'Spain', 'UK')
order by Country asc

select * from Customers
where Fax IS NULL

select * from Products
where UnitsInStock < UnitsOnOrder and ReorderLevel != 0

select FirstName,LastName from Employees
where Year (HireDate) = 1993

select * from Products
where UnitPrice between 50 and 100

--------------------------------
--------------------------------

--Function
select
	count(*) as unit,
	avg(UnitPrice) as avg,
	max(UnitPrice) as max,
	min(UnitPrice) as min,
	sum(UnitsInStock) as Sumunit
from Products
where CategoryID = 1

--Group by
select 
	CategoryID,
	COUNT(*) as ProductCount
from Products
group by categoryID

--Group by
select ReceiptID,sum(UnitPrice*Quantity) as sum 
from Details
group by ReceiptID

--Having
select CategoryID, count(*) as unit from Products
group by CategoryID
having count(*) >2

--Group by having Sum< 100
select ReceiptID,sum(UnitPrice*Quantity) as sum
from Details
group by ReceiptID
having sum(UnitPrice*Quantity) < 100

--Ex1
select Country,count(*)
from Customers
group by Country
having count(Country) > 3
order by count(*) desc

--Ex2
select top(5) OrderID,count(*) 
from [Order Details]
group by OrderID
having count(*) = 1
order by OrderID desc

--Ex3
select CategoryID,avg(UnitPrice) as avg,max(UnitPrice) as max,min(UnitPrice) as min
from Products
where SupplierID < 10
Group by CategoryID
having AVG(UnitPrice) < 20

--Ex4
select EmployeeID,count(*) as Reciept 
from Orders
where ShipCountry = 'USA' AND year(OrderDate)= 1997
Group by EmployeeID
having count(*) >= 10
