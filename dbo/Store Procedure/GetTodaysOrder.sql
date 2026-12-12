

CREATE PROCEDURE [dbo].[GetTodaysOrderStatus]
	@OrderID int null,
	@OrderStatus int null,
	@OrderDate datetime 
AS     
	SELECT [OrderID], [OrderStatus],[CustomerName],[TotalAmount], [OrderDate]
	FROM [dbo].[Orders]
	WHERE ([OrderID] = @OrderID OR @OrderID IS NULL)
	  AND ([OrderStatus] = @OrderStatus OR @OrderStatus IS NULL)
	  AND ([OrderDate] = @OrderDate )  



