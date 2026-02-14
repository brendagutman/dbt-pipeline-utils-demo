{{ config(materialized='table') }}

    select
    null::text as "subject_id",
    null::text as "sex",
    null::text as "ethnicity",
    null::text as "down_syndrome_status",
    null::integer as "age_at_last_vital_status",
    null::text as "vital_status",
    null::integer as "age_at_first_engagement"
    from {{ ref('include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024') }}
    