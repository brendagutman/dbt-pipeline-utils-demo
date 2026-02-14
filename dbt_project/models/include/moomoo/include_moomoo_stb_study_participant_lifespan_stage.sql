{{ config(materialized='table') }}

    select
    null::text as "study_study_id",
    null::text as "participant_lifespan_stage"
    from {{ ref('include_moomoo_src_participants') }}
    