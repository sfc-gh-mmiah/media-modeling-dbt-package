--This DBT project is connected to my github dbt project repo: https://github.com/sfc-gh-mmiah/media-modeling-dbt-package
--Authentication to githib is done through PAT token created on Github


--Run the entire dbt model - then view logs/traces in "transformatons" UI PACKAGE
EXECUTE DBT PROJECT DBT_SAMPLE_MEDIA_DB.ANALYTICS.GIT_MEDIA_MODEL ARGS = 'run --target prod';


--profile.yml contains information about where prod and dev schemas are located
--Clicking in the tab section below allows you to interact with Snowflakes dbt UI