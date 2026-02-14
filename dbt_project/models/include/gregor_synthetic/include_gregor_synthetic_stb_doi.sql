{{ config(materialized='table') }}

    select
    null::text as "doi",
    null::text as "bibliographic_reference"
    from {{ ref('include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024') }}
    