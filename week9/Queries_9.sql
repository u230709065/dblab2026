use company;
delimiter ss
create procedure selectCustomerByCountry(in c varchar(45) )
begin
	select * from Customers 
    where Country = c;
end ss
delimiter ;

set @Country = "France";
select @Country;
call selectCustomerByCountry(@Country);
select @Country;

set @Country2 = "Spain";
call selectCustomerByCountry(@Country2);

delimiter ss 
create procedure GetOrderCountByShipp2(in shipperInput varchar(45) , out count  int)
begin
	select count(OrderID) into count
    from Orders o
    join Shippers s on o.ShipperID = s.ShipperID
    where ShipperName = shipperInput;
end ss
delimiter ;

set @orderCount = 0;
select @orderCount;
call GetOrderCountByShipp2("United Package" , @orderCount);
select @orderCount;


delimiter ss
create procedure getCustomerSalesOut(in customerIdInput int , out outName varchar(255) , out outSales float)
begin
	select CustomerName into outName
    from Customers
    where CustomerID = customerIdInput;
    
    select ifnull(sum(p.Price * od.Quantity) , 0) into outSales
    from Orders o 
    join OrderDetails  od on o.OrderId = od.OrderID
    join  Products p on p.ProductID = od.ProductID
    where o.CustomerID = customerIdInput;
end ss
delimiter ;    

call getCustomerSalesOut(1 , @name , @sales); select @name , @sales ; 


