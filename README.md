# Terraform RouterBase Config Module

[RouterBase](https://routerbase.com) provides an OpenAI-compatible API gateway at `https://routerbase.com/v1`.

This Terraform module produces RouterBase environment variables and OpenAI-compatible aliases for app, CI, Kubernetes, and platform automation workflows.

## Usage

```hcl
module "routerbase" {
  source  = "RouterBase/config/routerbase"
  version = "0.1.0"

  api_key = var.routerbase_api_key
  model   = "google/gemini-2.5-flash"
}

output "routerbase_base_url" {
  value = module.routerbase.base_url
}
```

When used directly from GitHub before importing into Terraform Registry:

```hcl
module "routerbase" {
  source = "github.com/RouterBase/terraform-routerbase-config?ref=v0.1.0"

  api_key = var.routerbase_api_key
}
```

## Outputs

- `base_url`: RouterBase OpenAI-compatible base URL.
- `model`: Default RouterBase model identifier.
- `environment`: map of RouterBase and OpenAI-compatible environment variables.
- `dotenv`: dotenv-style configuration snippet.

## Links

- [RouterBase](https://routerbase.com)
- [RouterBase docs](https://docs.routerbase.com/)
- [Chat completions API](https://docs.routerbase.com/api-reference/chat-completions)

## License

MIT
