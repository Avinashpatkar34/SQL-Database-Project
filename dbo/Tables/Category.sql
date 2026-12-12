CREATE TABLE [dbo].[Category] (
    [CategoryID]   INT            IDENTITY (1, 1) NOT NULL,
    [CategoryName] NVARCHAR (100) NOT NULL,
    [Description]  NVARCHAR (500) NULL,
    [categorytype] NCHAR(10) NULL, 
    PRIMARY KEY CLUSTERED ([CategoryID] ASC),
    UNIQUE NONCLUSTERED ([CategoryName] ASC)
);

