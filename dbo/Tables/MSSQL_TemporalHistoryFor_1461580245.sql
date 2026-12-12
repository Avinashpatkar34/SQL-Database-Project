CREATE TABLE [dbo].[MSSQL_TemporalHistoryFor_1461580245] (
    [PriceID]       INT             NOT NULL,
    [ProductID]     INT             NOT NULL,
    [CurrentPrice]  DECIMAL (10, 2) NOT NULL,
    [EffectiveDate] DATE            NULL,
    [SysStartTime]  DATETIME2 (7)   NOT NULL,
    [SysEndTime]    DATETIME2 (7)   NOT NULL
);


GO
CREATE CLUSTERED INDEX [ix_MSSQL_TemporalHistoryFor_1461580245]
    ON [dbo].[MSSQL_TemporalHistoryFor_1461580245]([SysEndTime] ASC, [SysStartTime] ASC);

