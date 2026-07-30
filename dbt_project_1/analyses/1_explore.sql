{# ''' to test queries will not be included in any builds/projects'''#}

SELECT * FROM {{ ref('bronze_sales') }}
