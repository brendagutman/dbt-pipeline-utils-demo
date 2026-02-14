{% set source_table = var('source_table', none ) %}
{% if source_table %}
    select
    concept_curie::text as "concept_curie",
    display::text as "display"
    from {{ ref(source_table) }}


{% else %}
    select 1 as compile_placeholder where false
{% endif %}
    