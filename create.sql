CREATE TABLE [STG].[dbo].[stg_ge_dim_entity_contact]
(
    mispar_yeshut      BIGINT,
    connection_type    NVARCHAR(50),
    connection_value   NVARCHAR(255),
    esek_shem          NVARCHAR(255),
    source_update_date DATETIME,
    source_table       NVARCHAR(100),
    domain_name        NVARCHAR(255),
    maarach_key        BIGINT,
    maarach_id         INT,
    maarach_name       NVARCHAR(100),
    entity_key         BIGINT,
    insert_date        DATETIME DEFAULT (getdate()),
    update_date        DATETIME DEFAULT (getdate()),
    rcrd_id            BIGINT IDENTITY(1,1) NOT NULL,
    CONSTRAINT [PK_stg_ge_dim_entity_contact] PRIMARY KEY CLUSTERED (rcrd_id ASC)
    WITH (
        PAD_INDEX                   = OFF,
        STATISTICS_NORECOMPUTE      = OFF,
        IGNORE_DUP_KEY              = OFF,
        ALLOW_ROW_LOCKS             = ON,
        ALLOW_PAGE_LOCKS            = ON,
        OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF
    ) ON [PRIMARY]
) ON [PRIMARY]
GO
CREATE UNIQUE NONCLUSTERED INDEX [AK_stg_ge_dim_entity_contact]
ON [STG].[dbo].[stg_ge_dim_entity_contact]
(
    mispar_yeshut,
    connection_type,
    connection_value,
    source_table
)
WITH (
    PAD_INDEX                   = OFF,
    STATISTICS_NORECOMPUTE      = OFF,
    SORT_IN_TEMPDB              = OFF,
    IGNORE_DUP_KEY              = OFF,
    DROP_EXISTING               = OFF,
    ONLINE                      = OFF,
    ALLOW_ROW_LOCKS             = ON,
    ALLOW_PAGE_LOCKS            = ON,
    OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF
)
GO