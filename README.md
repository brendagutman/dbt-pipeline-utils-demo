# dbt-pipeline-utils-demo
The purpose of this repo is to allow for dbt_pipeline_utils(alias 'pipeline utils') users to familiarize themselves with the package before use within a dbt pipeline. 

## Workflow Overview

This project uses a three-step process for building data transformation pipelines:

1. **Import Data** — Uses `import_data` to load study data into the pipeline database. This is optional in production, but required for this demo.
2. **Generate Pipeline** — Uses `generate_pipeline` to create dbt models based on study configuration
3. **Run Models** — Executes `dbt run` to transform the data

The workflow is designed to be repeatable and scalable, allowing you to add new studies without manually modifying existing models.

## Study Configuration Files
<!-- TODO add data/example_data -->

## Requirements
1. Create and activate a virtual environment (OPTIONAL - recommended):
** NOTE: SOME recommend using pyenv.
```bash

# Step 1: cd into the directory to store the venv

# Step 2: run this code. It will create the virtual env named utils_venv in the current directory.
python3 -m venv utils_venv

# Step 3: run this code. It will activate the utils_venv environment
source utils_venv/bin/activate # On Windows: venv\Scripts\activate

# You are ready for installations! 
# If you want to deactivate the venv run:
deactivate
```

2. Install requirements from the root of the repository.
```bash
pip install -r requirements.txt
```

3. Windows requirement - Create a tmp directory for the duckdb database.
```bash
mkdir C:\tmp
```

## Detailed Workflow

### Step 1: Import Study Data
This command:
- Loads CSV files into the database (DuckDB is used in this demo)
- Creates source tables that dbt can reference. Importing data is not always necessary, but available in this demo.

```bash

# Run commands from the dbt_project dir
cd dbt_project

# import_data -sc {study config path} -d {pipeline data path}
import_data -sc '_study_data/moomoo/_moomoo_study.yaml' -d '_pipeline_data'

```

### Step 2: Generate Pipeline Models
- Uses a `{root_dir}/_study_data/{study_id}/_{study_id}_study.yaml` to generate all documents needed for the study, in the correct file locations defined for the organization.  
- Rerun the utils generation if needed. Many docs files are generated with the utils. These can be HARD to keep up with if not generating them programmatically. If one of the data dictionaries has an error, fix the data dictionary, and rerun the generation script. The **generation script will not overwrite files**. If you need these regenerated, delete the files manually before re-running the generation script.

```bash
# generate_pipeline -sc {study config path} -d {pipeline data path}
generate_pipeline -sc '_study_data/moomoo/_moomoo_study.yaml' -d '_pipeline_data'

# Use this command to view available data
dbt show --select include_moomoo_src_condition
```

### Step 3: Run Models
Displays the results of a specific model to verify the pipeline is working.
Additional commands have been generated for you.

Run these models in dbt.
```bash
dbt run --select include_moomoo_src_condition; 
dbt run --select include_moomoo_src_participants;
dbt run --select include_moomoo_stb_subject;
dbt run --select alpha_subject --vars '{"source_table": "include_moomoo_stb_subject", "target_schema": "access"}';
dbt run --select fhir_alpha_subject;
```
You can also view the results of a source model.
```bash
dbt show --select include_moomoo_src_participants;
```

When we view the intermediate and export tables, we will see that they are empty. The work of harmonizing data has not been done yet. These utilities populate the empty shells of the models with NULL. You'll need to harmonize the data to see more!

`include_moomoo_stb_subject`, `alpha_subject`, and `fhir_alpha_subject` will be empty tables with `show` as below:
```bash
dbt show --select include_moomoo_stb_subject
dbt show --select alpha_subject --vars '{"source_table": "include_moomoo_stb_subject", "target_schema": "access"}'
dbt show --select fhir_alpha_subject
```

### Step 4: Harmonize some data and rerun the internal and export models
To see data flow through our dbt models, replace the select statement in 'dbt_project/models/include/moomoo/include_moomoo_stb_subject.sql' with the following:
```sql
    select
    participant_global_id::text as "subject_id",
    'participant'::text as "subject_type",
    'human'::text as "organism_type"
```

Now when you `show` the downstream tables, they will have the correct data!
```bash

dbt run --select include_moomoo_stb_subject;
dbt run --select alpha_subject --vars '{"source_table": "include_moomoo_stb_subject", "target_schema": "access"}';
dbt run --select fhir_alpha_subject;

# Review results
dbt show --select alpha_subject  --vars '{"source_table": "include_moomoo_stb_subject", "target_schema": "access"}'
dbt show --select fhir_alpha_subject

```

### Step 6: Generating Documentation

```bash
# Generate and serve dbt docs
dbt docs generate
dbt docs serve
# Opens browser at http://localhost:8000
```


### Step 7: Add an additional study
By running the commands below, you'll repeat steps 1-2 adding a second study to the pipeline `gregor_synthetic`. 

```bash
generate_pipeline -sc '_study_data/gregor_synthetic/_gregor_synthetic_study.yaml' -d '_pipeline_data'
import_data -sc '_study_data/gregor_synthetic/_gregor_synthetic_study.yaml' -d '_pipeline_data'
```

### Step 8: Practice running commands
dbt run --select include_gregor_synthetic_src_gregor_synthetic_phenotype; 
dbt run --select include_gregor_synthetic_src_gregor_synthetic_participant_revised07aug2024;
dbt run --select include_gregor_synthetic_stb_subject;
dbt run --select alpha_subject --vars '{"source_table": "include_gregor_synthetic_stb_subject", "target_schema": "access"}';
dbt run --select fhir_alpha_subject;



### Development Tools

- [Harlequin](https://harlequin.sh/) — SQL IDE for interactive DuckDB querying
  ```bash
  # Once setup, run this command to query via the terminal
  harlequin -r "/tmp/dbt.duckdb"
  ```

- [dbt-pipeline-utils GitHub](https://github.com/NIH-NCPI/pipeline-utils) — Main utilities repository
```bash
# Uninstall and reinstall the utils if necessary.
pip uninstall dbt_pipeline_utils 
pip install --no-cache-dir "dbt_pipeline_utils @ git+https://github.com/NIH-NCPI/pipeline-utils.git@bg/refactor_test_utils"
```

### dbt Resources
- [dbt Documentation](https://docs.getdbt.com/docs/introduction) — Learn dbt fundamentals
- [dbt Discourse](https://discourse.getdbt.com/) — Common questions and answers
- [dbt Community Slack](https://community.getdbt.com/) — Real-time discussions and support
- [dbt Events](https://events.getdbt.com) — Webinars and conferences
- [dbt Blog](https://blog.getdbt.com/) — Best practices and updates


### Starting a dbt pipeline repo from scratch. Steps to set up this demo. 
- Create and pull down a new GitHub repo
- Run `dbt init` in the terminal - name the project 'dbt_project'
- Create a data dir for study specific data. Demo purposes - demo_project/_study_data
- Gather study data and store locally.
- Create a data dir for pipeline specific data. Demo purposes - demo_project/_pipeline_data
- Gather pipeline specific data and store locally.
- Add gitignore
- delete root dbt_project.yml to be regenerated by the utils
- Add and run requirements.txt
