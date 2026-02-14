{% set source_table = var('source_table', none ) %}
{% if source_table %}
    select
    study_study_id::text as "study_study_id",
    funding_source::text as "funding_source"
    from {{ ref(source_table) }}


{% else %}
    select 1 as compile_placeholder where false
{% endif %}
    