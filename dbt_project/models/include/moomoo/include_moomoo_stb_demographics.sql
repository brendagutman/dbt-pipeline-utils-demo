{{ config(materialized='table') }}

    select
    'participant_global_id'::text as "subject_id",
    null::text as "sex",
    null::text as "ethnicity",
    null::text as "down_syndrome_status",
    null::integer as "age_at_last_vital_status",
    null::text as "vital_status",
    null::integer as "age_at_first_engagement"
    from {{ ref('include_moomoo_src_participants') }}
    