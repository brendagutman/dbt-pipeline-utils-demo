{{ config(materialized='table') }}

    select
    null::text as "study_id",
    null::text as "parent_study",
    null::text as "study_title",
    null::text as "study_code",
    null::text as "study_short_name",
    null::text as "study_description",
    null::text as "selection_criteria",
    null::text as "website",
    null::integer as "expected_number_of_participants",
    null::integer as "actual_number_of_participants",
    null::text as "acknowledgments",
    null::text as "citation_statement",
    null::text as "doi",
    null::integer as "vbr_id"
    from {{ ref('include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024') }}
    