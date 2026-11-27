use conmpany;
#1) Shows the customer locations.
#select CustomerName , Country from Customers;

create view view_customer_locations as select CustomerName , Country from Customers;

select * from view_customer_locations;

#2) Total quantity ordered for each product.
create view view_product_sales as
select P.ProductName , sum(OD.Quantity) as totalQuantity
from OrderDetails OD
join Products P on OD.ProductId = P.ProductId
group by P.ProductName;

select * from view_product_sales
Where totalQuantity < 159;

#3) Countries With the Most Customers.
create view view_customer_count as 
select
	Country , count(*) as TotalCustomers
from Customers
group by Country
order by TotalCustomers desc;

select * from view_customer_count;

#4) Orders with Shipper Information.
create view view_order_shipper as
select O.OrderID , O.OrderDate , C.CustomerName , S.ShipperName
from Orders O
join Customers C on O.CustomerID = C.CustomerID
join Shippers S on O.ShipperID = S.ShipperID;

select * from view_order_shipper;

select ShipperName , Count(*) as OrderCount
from view_order_shipper
group by ShipperName
order by OrderCount desc;
