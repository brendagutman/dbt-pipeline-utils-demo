{{ config(materialized='table') }}

    select
    null::integer as "id",
    null::text as "bibliographic_reference",
    null::text as "website"
    from {{ ref('include_moomoo_src_participants') }}
    