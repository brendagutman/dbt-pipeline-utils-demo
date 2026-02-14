{% set source_table = var('source_table', none ) %}
{% if source_table %}
    select
    study_study_id::text as "study_study_id",
    publication_id::integer as "publication_id"
    from {{ ref(source_table) }}


{% else %}
    select 1 as compile_placeholder where false
{% endif %}
    