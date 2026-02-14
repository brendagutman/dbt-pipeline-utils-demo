{{ config(materialized='table') }}

    select
    null::integer as "virtualbiorepository_id",
    null::text as "external_id"
    from {{ ref('include_moomoo_src_participants') }}
    