CREATE TABLE [dbo].[Customer]
(
	[Id] INT NOT NULL PRIMARY KEY, 
    [CustomerName] NCHAR(10) NULL, 
    [Mobileno] NCHAR(10) NULL, 
    [EmailID] NCHAR(10) NULL, 
    [Gender] NCHAR(10) NULL, 
    [isactive] BIT NULL
)
