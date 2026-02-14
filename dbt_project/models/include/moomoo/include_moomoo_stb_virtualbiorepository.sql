{{ config(materialized='table') }}

    select
    null::integer as "id",
    null::text as "name",
    null::text as "institution",
    null::text as "website",
    null::text as "vbr_readme"
    from {{ ref('include_moomoo_src_participants') }}
    