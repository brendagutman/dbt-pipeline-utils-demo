{{ config(materialized='table') }}

    select
    null::text as "study_study_id",
    null::text as "clinical_data_source_type"
    from {{ ref('include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024') }}
    