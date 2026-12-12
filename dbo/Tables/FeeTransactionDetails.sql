CREATE TABLE [dbo].[FeeTransactionDetails]
(
	[Id] INT NOT NULL PRIMARY KEY, 
    [PayeeID] INT NULL, 
    [IsPaid] BIT NULL, 
    [IsRecon] BIT NULL, 
    [TransactionDate] DATETIME NULL, 
    [ApplicatioID] INT NULL
)
