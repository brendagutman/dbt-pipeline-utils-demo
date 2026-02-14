{{ config(materialized='table') }}

    select
    null::integer as "id",
    null::text as "bibliographic_reference",
    null::text as "website"
    from {{ ref('include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024') }}
    