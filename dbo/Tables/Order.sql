CREATE TABLE [dbo].[Order] (
    [OrderID]      BIGINT          IDENTITY (1, 1) NOT NULL,
    [OrderDate]    DATE            NOT NULL,
    [CustomerName] NVARCHAR (100)  NOT NULL,
    [TotalAmount]  DECIMAL (12, 2) NOT NULL,
    [OrderStatus]  NVARCHAR (20)   DEFAULT ('Pending') NULL,
    CONSTRAINT [PK_Order] PRIMARY KEY CLUSTERED ([OrderID] ASC, [OrderDate] ASC) ON [PS_OrderDate] ([OrderDate]),
    CHECK ([OrderStatus]='Cancelled' OR [OrderStatus]='Delivered' OR [OrderStatus]='Shipped' OR [OrderStatus]='Processing' OR [OrderStatus]='Pending'),
    CHECK ([TotalAmount]>(0))
) ON [PS_OrderDate] ([OrderDate]);


GO
CREATE NONCLUSTERED INDEX [IX_Order_Customer]
    ON [dbo].[Order]([CustomerName] ASC)
    ON [PS_OrderDate] ([OrderDate]);

