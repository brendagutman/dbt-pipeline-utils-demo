{{ config(materialized='table') }}

    select
    null::text as "demographics_subject_id",
    null::text as "external_id"
    from {{ ref('include_moomoo_src_participants') }}
    