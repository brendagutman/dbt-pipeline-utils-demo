{{ config(materialized='table') }}

    select
    null::text as "concept_curie",
    null::text as "display"
    from {{ ref('include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024') }}
    