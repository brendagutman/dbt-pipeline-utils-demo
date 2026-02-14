{{ config(materialized='table') }}

    select
    ROW_NUMBER() OVER () AS "include_index",
    "phenotype_id"::text as "phenotype_id",
    "additional_details"::text as "additional_details",
    "additional_modifiers"::text as "additional_modifiers",
    "onset_age_range"::text as "onset_age_range",
    "ontology"::text as "ontology",
    "participant_id"::text as "participant_id",
    "presence"::text as "presence",
    "term_id"::text as "term_id"
    from {{ source('gregor_synthetic', 'gregor_synthetic_phenotype') }}
    