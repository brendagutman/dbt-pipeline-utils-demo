{{ config(materialized='table') }}

    select
    null::integer as "virtualbiorepository_id",
    null::integer as "contact_id"
    from {{ ref('include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024') }}
    