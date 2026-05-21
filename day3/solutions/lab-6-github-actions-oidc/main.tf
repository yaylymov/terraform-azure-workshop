data "azurerm_subscription" "current" {}

resource "azuread_application" "ci" {
  display_name = var.app_display_name
}

resource "azuread_service_principal" "ci" {
  client_id = azuread_application.ci.client_id
}

# Trust JWTs from main branch
resource "azuread_application_federated_identity_credential" "main" {
  application_id = azuread_application.ci.id
  display_name   = "github-main"
  description    = "Trust pipelines running on main."
  audiences      = ["api://AzureADTokenExchange"]
  issuer         = "https://token.actions.githubusercontent.com"
  subject        = "repo:${var.github_owner}/${var.github_repo}:ref:refs/heads/main"
}

# Trust PRs (plan-only)
resource "azuread_application_federated_identity_credential" "pr" {
  application_id = azuread_application.ci.id
  display_name   = "github-pr"
  description    = "Trust pipelines running on pull requests."
  audiences      = ["api://AzureADTokenExchange"]
  issuer         = "https://token.actions.githubusercontent.com"
  subject        = "repo:${var.github_owner}/${var.github_repo}:pull_request"
}

# Trust the production environment (apply with manual approval)
resource "azuread_application_federated_identity_credential" "env" {
  application_id = azuread_application.ci.id
  display_name   = "github-env-prod"
  description    = "Trust pipelines targeting the production environment."
  audiences      = ["api://AzureADTokenExchange"]
  issuer         = "https://token.actions.githubusercontent.com"
  subject        = "repo:${var.github_owner}/${var.github_repo}:environment:${var.production_environment_name}"
}

resource "azurerm_role_assignment" "contributor" {
  scope                = data.azurerm_subscription.current.id
  role_definition_name = "Contributor"
  principal_id         = azuread_service_principal.ci.object_id
}
