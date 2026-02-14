{% set source_table = var('source_table', none ) %}
{% if source_table %}
    select
    id::integer as "id",
    name::text as "name",
    institution::text as "institution",
    website::text as "website",
    vbr_readme::text as "vbr_readme"
    from {{ ref(source_table) }}


{% else %}
    select 1 as compile_placeholder where false
{% endif %}
    