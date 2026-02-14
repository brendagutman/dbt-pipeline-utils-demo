{{ config(materialized='table') }}

    select
    null::text as "study_study_id",
    null::text as "data_category"
    from {{ ref('include_moomoo_src_participants') }}
    