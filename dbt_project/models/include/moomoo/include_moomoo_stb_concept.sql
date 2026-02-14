{{ config(materialized='table') }}

    select
    null::text as "concept_curie",
    null::text as "display"
    from {{ ref('include_moomoo_src_participants') }}
    