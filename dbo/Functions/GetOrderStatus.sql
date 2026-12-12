CREATE FUNCTION dbo.GetOrderStatus
(
  @OrderID INT 
)
RETURNs nvarchar(20)
AS begin 
   declare @status nvarchar(20);

  select @status= orderstatus from [order] where orderid=@OrderID
  return @status ;
  end 