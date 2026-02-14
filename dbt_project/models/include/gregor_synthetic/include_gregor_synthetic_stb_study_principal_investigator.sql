{{ config(materialized='table') }}

    select
    null::text as "study_study_id",
    null::integer as "principal_investigator_id"
    from {{ ref('include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024') }}
    