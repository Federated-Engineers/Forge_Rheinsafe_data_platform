resource "dbtcloud_repository" "github_repo" {
  project_id = dbtcloud_project.rheinsafe_project.id

  remote_url             = "git://github.com/Federated-Engineers/Forge_Rheinsafe_data_platform.git"
  github_installation_id = "150067907"
  git_clone_strategy     = "github_app"
}

resource "dbtcloud_project_repository" "project_repository" {
  project_id    = dbtcloud_project.rheinsafe_project.id
  repository_id = dbtcloud_repository.github_repo.repository_id
}