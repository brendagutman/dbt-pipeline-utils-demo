{{ config(materialized='table') }}

    select
    null::text as "study_study_id",
    null::text as "clinical_data_source_type"
    from {{ ref('include_moomoo_src_participants') }}
    