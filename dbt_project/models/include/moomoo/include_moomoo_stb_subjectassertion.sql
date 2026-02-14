{{ config(materialized='table') }}

    select
    null::text as "assertion_id",
    null::text as "subject_id",
    null::text as "assertion_provenance",
    null::integer as "age_at_assertion",
    null::integer as "age_at_event",
    null::integer as "age_at_resolution",
    null::text as "concept_source",
    null::text as "value_number",
    null::text as "value_source",
    null::text as "value_units",
    null::text as "value_units_source"
    from {{ ref('include_moomoo_src_participants') }}
    