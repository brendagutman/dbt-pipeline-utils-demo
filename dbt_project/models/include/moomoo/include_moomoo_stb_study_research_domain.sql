{{ config(materialized='table') }}

    select
    null::text as "study_study_id",
    null::text as "research_domain"
    from {{ ref('include_moomoo_src_participants') }}
    