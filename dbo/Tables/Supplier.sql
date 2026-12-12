CREATE TABLE [dbo].[Supplier] (
    [SupplierID]   INT            IDENTITY (1, 1) NOT NULL,
    [SupplierName] NVARCHAR (100) NOT NULL,
    [Country]      NVARCHAR (50)  NOT NULL,
    [Email]        NVARCHAR (100) NULL,
    [Phone]        NVARCHAR (20)  NULL,
    [CreatedDate]  DATETIME2 (7)  DEFAULT (getutcdate()) NULL,
    PRIMARY KEY CLUSTERED ([SupplierID] ASC),
    UNIQUE NONCLUSTERED ([SupplierName] ASC)
);

