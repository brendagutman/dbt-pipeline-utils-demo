{{ config(materialized='table') }}

    select
    null::text as "subject_id",
    null::text as "subject_type",
    null::text as "organism_type"
    from {{ ref('include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024') }}
    