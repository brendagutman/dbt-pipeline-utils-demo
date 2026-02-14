{% set source_table = var('source_table', none ) %}
{% if source_table %}
    select
    id::integer as "id",
    name::text as "name",
    institution::text as "institution",
    invesitgator_title::text as "invesitgator_title",
    email::text as "email"
    from {{ ref(source_table) }}


{% else %}
    select 1 as compile_placeholder where false
{% endif %}
    