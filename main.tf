locals {
  routerbase_env = {
    ROUTERBASE_BASE_URL = var.base_url
    ROUTERBASE_MODEL    = var.model
  }

  routerbase_secret_env = var.api_key == "" ? {} : {
    ROUTERBASE_API_KEY = var.api_key
  }

  openai_compatible_env = var.export_openai_compatible_names ? merge(
    {
      OPENAI_BASE_URL = var.base_url
    },
    var.api_key == "" ? {} : {
      OPENAI_API_KEY = var.api_key
    }
  ) : {}

  environment = merge(
    local.routerbase_env,
    local.openai_compatible_env,
    local.routerbase_secret_env
  )
}
