{% set source_table = var('source_table', none ) %}
{% if source_table %}
    select
    subject_id::text as "subject_id",
    subject_type::text as "subject_type",
    organism_type::text as "organism_type"
    from {{ ref(source_table) }}


{% else %}
    select 1 as compile_placeholder where false
{% endif %}
    