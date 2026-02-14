{% set source_table = var('source_table', none ) %}
{% if source_table %}
    select
    publication_id::integer as "publication_id",
    external_id::text as "external_id"
    from {{ ref(source_table) }}


{% else %}
    select 1 as compile_placeholder where false
{% endif %}
    