{{ config(materialized='table') }}

    select
    ROW_NUMBER() OVER () AS "include_index",
    "Study Code"::text as "study_code",
    "Participant Global ID"::text as "participant_global_id",
    "Participant External ID"::text as "participant_external_id",
    "Family ID"::text as "family_id",
    "Family Type"::text as "family_type",
    "Father ID"::text as "father_id",
    "Mother ID"::text as "mother_id",
    "Sibling ID"::text as "sibling_id",
    "Other Family Member ID"::text as "other_family_member_id",
    "Family Relationship"::text as "family_relationship",
    "Sex"::text as "sex",
    "Race"::text as "race",
    "Ethnicity"::text as "ethnicity",
    "Down Syndrome Status"::text as "down_syndrome_status",
    "Age at First Patient Engagement"::integer as "age_at_first_patient_engagement",
    "First Patient Engagement Event"::text as "first_patient_engagement_event",
    "Outcomes Vital Status"::text as "outcomes_vital_status",
    "Age at Last Vital Status"::integer as "age_at_last_vital_status"
    from {{ source('moomoo', 'participants') }}
    