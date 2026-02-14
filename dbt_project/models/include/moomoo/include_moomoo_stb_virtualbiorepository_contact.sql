{{ config(materialized='table') }}

    select
    null::integer as "virtualbiorepository_id",
    null::integer as "contact_id"
    from {{ ref('include_moomoo_src_participants') }}
    