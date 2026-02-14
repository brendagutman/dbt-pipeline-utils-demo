{{ config(materialized='table') }}

    select
    null::text as "subject_id",
    null::text as "subject_type",
    null::text as "organism_type"
    from {{ ref('include_moomoo_src_participants') }}
    