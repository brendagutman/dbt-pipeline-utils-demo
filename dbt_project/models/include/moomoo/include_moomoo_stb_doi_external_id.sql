{{ config(materialized='table') }}

    select
    null::text as "doi_doi",
    null::text as "external_id"
    from {{ ref('include_moomoo_src_participants') }}
    