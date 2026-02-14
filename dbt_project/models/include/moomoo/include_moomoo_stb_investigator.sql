{{ config(materialized='table') }}

    select
    null::integer as "id",
    null::text as "name",
    null::text as "institution",
    null::text as "invesitgator_title",
    null::text as "email"
    from {{ ref('include_moomoo_src_participants') }}
    