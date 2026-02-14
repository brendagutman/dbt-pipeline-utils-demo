{{ config(materialized='table') }}

    select
    null::text as "study_study_id",
    null::integer as "publication_id"
    from {{ ref('include_moomoo_src_participants') }}
    