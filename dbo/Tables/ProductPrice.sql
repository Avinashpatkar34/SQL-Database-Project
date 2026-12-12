CREATE TABLE [dbo].[ProductPrice] (
    [PriceID]       INT                                                IDENTITY (1, 1) NOT NULL,
    [ProductID]     INT                                                NOT NULL,
    [CurrentPrice]  DECIMAL (10, 2)                                    NOT NULL,
    [EffectiveDate] DATE                                               NULL,
    [SysStartTime]  DATETIME2 (7) GENERATED ALWAYS AS ROW START HIDDEN NOT NULL,
    [SysEndTime]    DATETIME2 (7) GENERATED ALWAYS AS ROW END HIDDEN   NOT NULL,
    PRIMARY KEY CLUSTERED ([PriceID] ASC),
    PERIOD FOR SYSTEM_TIME ([SysStartTime], [SysEndTime])
)
WITH (SYSTEM_VERSIONING = ON (HISTORY_TABLE=[dbo].[MSSQL_TemporalHistoryFor_1461580245], DATA_CONSISTENCY_CHECK=ON));

