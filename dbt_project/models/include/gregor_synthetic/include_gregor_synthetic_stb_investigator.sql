{{ config(materialized='table') }}

    select
    null::integer as "id",
    null::text as "name",
    null::text as "institution",
    null::text as "invesitgator_title",
    null::text as "email"
    from {{ ref('include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024') }}
    