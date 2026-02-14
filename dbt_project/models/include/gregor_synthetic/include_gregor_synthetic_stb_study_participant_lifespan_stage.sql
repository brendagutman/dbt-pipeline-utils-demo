{{ config(materialized='table') }}

    select
    null::text as "study_study_id",
    null::text as "participant_lifespan_stage"
    from {{ ref('include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024') }}
    