{% set source_table = var('source_table', none ) %}
{% if source_table %}
    select
    virtualbiorepository_id::integer as "virtualbiorepository_id",
    contact_id::integer as "contact_id"
    from {{ ref(source_table) }}


{% else %}
    select 1 as compile_placeholder where false
{% endif %}
    