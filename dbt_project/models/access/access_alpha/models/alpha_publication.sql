{% set source_table = var('source_table', none ) %}
{% if source_table %}
    select
    id::integer as "id",
    bibliographic_reference::text as "bibliographic_reference",
    website::text as "website"
    from {{ ref(source_table) }}


{% else %}
    select 1 as compile_placeholder where false
{% endif %}
    