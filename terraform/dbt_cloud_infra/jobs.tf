resource "dbtcloud_job" "slim_ci" {
  name           = "RheinSafe Slim CI"
  is_active      = true
  project_id     = dbtcloud_project.rheinsafe_project.id
  environment_id = dbtcloud_environment.slim_ci.environment_id

  execute_steps = [
    "dbt build -s state:modified+ --fail-fast"
  ]

  deferring_environment_id = dbtcloud_environment.prod.environment_id

  generate_docs        = false
  run_generate_sources = false

  triggers = {
    github_webhook       = true
    git_provider_webhook = true
    schedule             = false
    on_merge             = false
  }
}

resource "dbtcloud_job" "production" {
  name           = "RheinSafe Production"
  is_active      = true
  project_id     = dbtcloud_project.rheinsafe_project.id
  environment_id = dbtcloud_environment.prod.environment_id

  execute_steps = [
    "dbt build"
  ]

  generate_docs = true

  triggers = {
    github_webhook       = false
    git_provider_webhook = false
    schedule             = false
    on_merge             = true
  }
}