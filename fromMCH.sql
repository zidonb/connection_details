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
        CAST([LK1_YESHUT] AS BIGINT) AS mispar_yeshut,
        u.connection_type,
        u.connection_value,
        NULL                            AS esek_shem,
        [UPDATE_DATE]                   AS source_update_date,
        'SR_LK_LAKOHOT_PRATIM'          AS source_table,
        N'רישום לקוח'                  AS domain_name,
        NULL                            AS maarach_key,
        NULL                            AS maarach_id,
        NULL                            AS maarach_name,
        NULL                            AS entity_key,
        ROW_NUMBER() OVER (
            PARTITION BY CAST([LK1_YESHUT] AS BIGINT), u.connection_type, u.connection_value, 'SR_LK_LAKOHOT_PRATIM'
            ORDER BY [UPDATE_DATE] DESC
        ) AS rn
    FROM [MCH].[dbo].[SR_LK_LAKOHOT_PRATIM]
    CROSS APPLY (
        VALUES
            ('mobile', CAST([LK1_TEL_NAYAD] AS NVARCHAR(255))),
            ('email',  CAST([LK1_EMAIL]     AS NVARCHAR(255)))
    ) u (connection_type, connection_value)
    Where u.connection_value IS NOT NULL
    AND u.connection_value <> ''

    UNION ALL

    SELECT
        CAST([MIS_YESHUT] AS BIGINT) AS mispar_yeshut,
        u.connection_type,
        u.connection_value,
        [SHEM_ESEK]                    AS esek_shem,
        [UPDATE_DATE]                  AS source_update_date,
        'MM_TEL_MA'                    AS source_table,
        N'הוצאה לפועל'                 AS domain_name,
        NULL                           AS maarach_key,
        NULL                           AS maarach_id,
        NULL                           AS maarach_name,
        NULL                           AS entity_key,
        ROW_NUMBER() OVER (
            PARTITION BY CAST([MIS_YESHUT] AS BIGINT), u.connection_type, u.connection_value, 'MM_TEL_MA'
            ORDER BY [UPDATE_DATE] DESC
        ) AS rn
    FROM [MCH].[dbo].[MM_TEL_MA]
    CROSS APPLY (
        VALUES
            ('email', CAST([E_MAIL_MH_GVIA] AS NVARCHAR(255)))
    ) u (connection_type, connection_value)
    Where u.connection_value IS NOT NULL
    AND u.connection_value <> ''

    UNION ALL

    SELECT
        CAST([KB_MIS_YESHUT] AS BIGINT) AS mispar_yeshut,
        u.connection_type,
        u.connection_value,
        [KB_SHEM_ESEK]                  AS esek_shem,
        [UPDATE_DATE]                   AS source_update_date,
        'MM_KDAM_BIKORET'               AS source_table,
        N'ניהול ספרים'                 AS domain_name,
        NULL                            AS maarach_key,
        NULL                            AS maarach_id,
        NULL                            AS maarach_name,
        NULL                            AS entity_key,
        ROW_NUMBER() OVER (
            PARTITION BY CAST([KB_MIS_YESHUT] AS BIGINT), u.connection_type, u.connection_value, 'MM_KDAM_BIKORET'
            ORDER BY [UPDATE_DATE] DESC
        ) AS rn
    FROM [MCH].[dbo].[MM_KDAM_BIKORET]
    CROSS APPLY (
        VALUES
            ('mobile',        CAST([KB_NAYAD]           AS NVARCHAR(255))),
            ('phone',         CAST([KB_TEL_NOSAF]       AS NVARCHAR(255))),
            ('phone',         CAST([KB_TEL_ESEK]        AS NVARCHAR(255))),
            ('manager_phone', CAST([KB_MANAGER_TELEFON] AS NVARCHAR(255))),
            ('email',         CAST([KB_EMAIL]           AS NVARCHAR(255)))
    ) u (connection_type, connection_value)
    Where u.connection_value IS NOT NULL
    AND u.connection_value <> ''

) AS mch_deduped
WHERE rn = 1