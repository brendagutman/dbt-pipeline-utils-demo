{{ config(materialized='table') }}

    select
    null::text as "subjectassertion_assertion_id",
    null::text as "value_concept_concept_curie"
    from {{ ref('include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024') }}
    