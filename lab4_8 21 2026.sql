-- Join (Full)
Select Products.ProductName,Categories.CategoryName

from Products join  Categories
on Products.CategoryID = Categories.CategoryID

--Join (Reduces)

Select ProductName,CategoryName,c.CategoryID

from Products as p join  Categories as c
on p.CategoryID = c.CategoryID

--

Select ProductName,
	   CompanyName
from Products as p
join Suppliers as s
	on p.SupplierID = s.SupplierID

--

select  o.OrderID,
		Convert(Varchar,OrderDate,6) as OrderDate,
		c.CompanyName

from Orders as o
join Customers as c
	on o.CustomerID = c.CustomerID
	
order by year(OrderDate) asc

--Ex.2.1

Select e.FirstName+SPACE(2)+e.LastName as EmpName,
	COUNT(OrderID) as OrderNum
from Employees as e
join Orders as o
	on e.EmployeeID = o.EmployeeID
group by
	e.FirstName+SPACE(2)+e.LastName

--Ex.2.2

Select c.CompanyName,
	   c.Country,
		Count(OrderID) as OrderNum

from Customers as c
join Orders as o
	on c.CustomerID = o.CustomerID

group by
	c.CompanyName,
	c.Country
order by OrderNum
	
--Ex 3.1

Select OrderID,CompanyName

from Orders as o
join Customers as c
	on o.CustomerID = c.CustomerID

--Ex 3.2

select ProductID,ProductName,CompanyName

From Products as p
join Suppliers as s
	on p.SupplierID = s.SupplierID
order by CompanyName desc

--Ex 4

select o.orderid,s.companyname as shipper
from orders as o
join shippers as s
on o.ShipVia = s.shipperid;


--Joinig 3 Collumn

select o.OrderID, CONVERT(varchar,OrderDate,6) as orderDate,c.CompanyName,
FirstName +SPACE(2)+ LastName as EmpName

from Orders as o
inner join Customers as c
	on o.CustomerID = c.CustomerID
join Employees as e 
	on e.EmployeeID = o.EmployeeID

--

select ProductID,ProductName,UnitPrice,CategoryName,CompanyName
from Products as p
join Suppliers as s
	on p.SupplierID = s.SupplierID
join Categories as c
	on c.CategoryID = p.CategoryID


--

select top 3 c.CategoryID,CategoryName,
	Format(sum(od.UnitPrice * od.Quantity * (1-od.Discount)),'N2') as Sales

from [Order Details] as od
join Products as p
	on od.ProductID = p.ProductID
join Categories as c
	on p.CategoryID = c.CategoryID

Group by c.CategoryID,c.CategoryName
order by 3 asc

--

select o.OrderID,c.CompanyName,p.ProductName,od.Quantity,
Format(od.UnitPrice * od.Quantity * (1-od.Discount),'N2') as Sales

from Customers as c
join Orders as o
	on c.CustomerID = o.CustomerID
join [Order Details] as od
	on o.OrderID = od.OrderID
join Products as p
	on p.ProductID = od.ProductID

--

select distinct c.CompanyName

from Products as p
join Suppliers as s
	on p.SupplierID = s.SupplierID
join [Order Details] as od
	on od.ProductID = p.ProductID
join Orders as o
	on o.OrderID = od.OrderID
join Customers as c
	on c.CustomerID = o.CustomerID

where s.Country = 'USA'


	
