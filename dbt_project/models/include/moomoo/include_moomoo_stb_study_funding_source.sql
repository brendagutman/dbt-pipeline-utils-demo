{{ config(materialized='table') }}

    select
    null::text as "study_study_id",
    null::text as "funding_source"
    from {{ ref('include_moomoo_src_participants') }}
    