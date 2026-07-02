SELECT
    mispar_yeshut,
    connection_type,
    connection_value,
    esek_shem,
    source_update_date,
    source_table,
    domain_name,
    maarach_key,
    maarach_id,
    maarach_name,
    entity_key
FROM (
    SELECT
        c.ip_id                              AS mispar_yeshut,
        u.connection_type,
        u.connection_value,
        g.esek_shem,
        g.update_date                       AS source_update_date,
        'ge_dim_ktovet_esek'                AS source_table,
        CASE g.maarach_key
            WHEN 1000 THEN N'מס הכנסה'
            WHEN 1001 THEN N'ניכויים'
            WHEN 1006 THEN N'מעמ'
        END                                 AS domain_name,
        g.maarach_key,
        CASE g.maarach_key
            WHEN 1000 THEN 60
            WHEN 1001 THEN 61
            WHEN 1006 THEN 81
        END                                 AS maarach_id,
        CASE g.maarach_key
            WHEN 1000 THEN N'מס הכנסה'
            WHEN 1001 THEN N'ניכויים'
            WHEN 1006 THEN N'מעמ'
        END                                 AS maarach_name,
        g.entity_key,
        ROW_NUMBER() OVER (
            PARTITION BY c.ip_id, u.connection_type, u.connection_value, 'ge_dim_ktovet_esek'
            ORDER BY g.update_date DESC
        ) AS rn
    FROM [DWH].[dbo].[ge_dim_ktovet_esek] g
    JOIN [DWH].[dbo].[ge_dim_entity] c
        ON g.entity_key = c.entity_key
    CROSS APPLY (
        VALUES
            ('phone', CAST([esek_telefone_1] AS NVARCHAR(255))),
            ('phone', CAST([esek_telefone_2] AS NVARCHAR(255))),
            ('fax',   CAST([esek_fax]         AS NVARCHAR(255))),
            ('email', CAST([esek_mail]        AS NVARCHAR(255)))
    ) u (connection_type, connection_value)
    WHERE g.maarach_key IN (1000, 1001, 1006)
      AND u.connection_value IS NOT NULL
      AND u.connection_value <> ''
) AS dwh_deduped
WHERE rn = 1