{{ config(materialized='table') }}

    select
    null::text as "subjectassertion_assertion_id",
    null::text as "external_id"
    from {{ ref('include_moomoo_src_participants') }}
    