{{ config(materialized='table') }}

    select
    null::text as "subjectassertion_assertion_id",
    null::text as "value_concept_concept_curie"
    from {{ ref('include_moomoo_src_participants') }}
    