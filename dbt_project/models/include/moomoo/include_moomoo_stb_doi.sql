{{ config(materialized='table') }}

    select
    null::text as "doi",
    null::text as "bibliographic_reference"
    from {{ ref('include_moomoo_src_participants') }}
    