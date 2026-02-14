{% set source_table = var('source_table', none ) %}
{% if source_table %}
    select
    doi::text as "doi",
    bibliographic_reference::text as "bibliographic_reference"
    from {{ ref(source_table) }}


{% else %}
    select 1 as compile_placeholder where false
{% endif %}
    