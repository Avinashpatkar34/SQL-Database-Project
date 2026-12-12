CREATE  function dbo.GetCustomer
( @customerid int )
returns table 
as   
return (
select * from Supplier  where supplierid=@customerid
)  