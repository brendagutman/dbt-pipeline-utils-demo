#!/bin/bash
dbt clean
dbt deps || { echo "Error: dbt deps failed. Exiting..."; exit 1; }
dbt seed #--full-refresh
# Source tables
dbt run --select include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024
dbt run --select include_gregor_synthetic_src_gregor_synthetic_phenotype
# Internal tables run commands
dbt run --select alpha_concept --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_study_participant_lifespan_stage --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_doi --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_study_principal_investigator --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_doi_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_study_program --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_demographics --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_study_publication --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_demographics_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_study_research_domain --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_demographics_race --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_study_study_design --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_investigator --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_subject --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_investigator_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_subjectassertion --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_publication --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_subjectassertion_concept --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_publication_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_subjectassertion_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_record_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_subjectassertion_value_concept --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_study --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_subject_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_study_clinical_data_source_type --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_virtualbiorepository --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_study_contact --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_virtualbiorepository_contact --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_study_data_category --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_virtualbiorepository_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_study_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt run --select alpha_study_funding_source --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
# Internal table tests
dbt test --select alpha_concept --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_study_participant_lifespan_stage --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_doi --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_study_principal_investigator --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_doi_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_study_program --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_demographics --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_study_publication --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_demographics_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_study_research_domain --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_demographics_race --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_study_study_design --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_investigator --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_subject --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_investigator_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_subjectassertion --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_publication --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_subjectassertion_concept --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_publication_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_subjectassertion_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_record_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_subjectassertion_value_concept --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_study --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_subject_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_study_clinical_data_source_type --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_virtualbiorepository --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_study_contact --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_virtualbiorepository_contact --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_study_data_category --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_virtualbiorepository_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_study_external_id --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
dbt test --select alpha_study_funding_source --vars '{"source_table": "include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024", "target_schema": "access"}'
# Export model run commands
dbt run --select fhir_alpha_concept
dbt run --select fhir_alpha_study_participant_lifespan_stage
dbt run --select fhir_alpha_doi
dbt run --select fhir_alpha_study_principal_investigator
dbt run --select fhir_alpha_doi_external_id
dbt run --select fhir_alpha_study_program
dbt run --select fhir_alpha_demographics
dbt run --select fhir_alpha_study_publication
dbt run --select fhir_alpha_demographics_external_id
dbt run --select fhir_alpha_study_research_domain
dbt run --select fhir_alpha_demographics_race
dbt run --select fhir_alpha_study_study_design
dbt run --select fhir_alpha_investigator
dbt run --select fhir_alpha_subject
dbt run --select fhir_alpha_investigator_external_id
dbt run --select fhir_alpha_subjectassertion
dbt run --select fhir_alpha_publication
dbt run --select fhir_alpha_subjectassertion_concept
dbt run --select fhir_alpha_publication_external_id
dbt run --select fhir_alpha_subjectassertion_external_id
dbt run --select fhir_alpha_record_external_id
dbt run --select fhir_alpha_subjectassertion_value_concept
dbt run --select fhir_alpha_study
dbt run --select fhir_alpha_subject_external_id
dbt run --select fhir_alpha_study_clinical_data_source_type
dbt run --select fhir_alpha_virtualbiorepository
dbt run --select fhir_alpha_study_contact
dbt run --select fhir_alpha_virtualbiorepository_contact
dbt run --select fhir_alpha_study_data_category
dbt run --select fhir_alpha_virtualbiorepository_external_id
dbt run --select fhir_alpha_study_external_id
dbt run --select fhir_alpha_study_funding_source
