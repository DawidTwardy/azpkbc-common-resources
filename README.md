# Boilerplate do IaC w podstawach rozwiązań chmurowych

# Subscription ID dla azurerm providers

Ustaw Twój individualny subscription ID jako zmienną środowiskową `ARM_SUBSCRIPTION_ID`.
Możesz to zrobić w pliku `~/.bashrc` lub `~/.zshrc`, zależnie od uzywanego shella,
wpisując poniższą linię (zamieniając `<your subscription id>` na Twój rzeczywisty ID):

```bash
# export ARM_SUBSCRIPTION_ID=<your subscription id>
```

## Dodatkowe narzędzia

Ten projekt zawiera dodatkowe narzędzia, które mogą być przydatne podczas pracy z infrastrukturą jako kod (IaC)
w chmurze. Poniżej znajdują się instrukcje dotyczące ich instalacji i konfiguracji.

### pre-commit

Pre-commit to narzędzie automatyzujące uruchamianie testów, formatowania i kontroli jakości kodu przed każdym
commitem. W tym projekcie pre-commit sprawdza m.in. poprawność plików OpenTofu/Terraform, bezpieczeństwo
oraz formatowanie.

**Instalacja:**

```bash
pip install pre-commit
```

**Aktywacja w projekcie:**

```bash
pre-commit install
```

**Ręczne uruchomienie wszystkich hooków:**

```bash
pre-commit run --all-files
```

W razie problemów z hookami, można je pominąć podczas commita używając flagi `--no-verify`:

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.10 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | ~> 4.48 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | 4.49.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [azurerm_resource_group.boilerplate](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/resource_group) | resource |
| [azurerm_subscription.current](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/subscription) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_default_tags"></a> [default\_tags](#input\_default\_tags) | Typowe tagi dla zasobów. | <pre>object({<br/>    environment = string<br/>    project     = string<br/>    lab         = string<br/>    group       = string<br/>    subgroup    = string<br/>    owner       = string<br/>  })</pre> | <pre>{<br/>  "environment": "dev",<br/>  "group": "14Kx",<br/>  "lab": "02",<br/>  "owner": "Xavras Wyżryn",<br/>  "project": "prc-lab",<br/>  "subgroup": "K0x"<br/>}</pre> | no |
| <a name="input_location"></a> [location](#input\_location) | Azure region - konto EDU ma ograniczoną listę regionów do:<br/>- germanywestcentral<br/>- switzerlandnorth<br/>- francecentral<br/>- swedencentral<br/>- norwayeast<br/>Wobec tego niektórych zasobów np. Key Vault nie da się utworzyć poza tymi regionami | `string` | `"swedencentral"` | no |
| <a name="input_project"></a> [project](#input\_project) | Project name | `string` | `"azpkbc-tf-boilerplate"` | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | Resource group name | `string` | `"azpkbc-tf-boilerplate-test"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_resource_group_id"></a> [resource\_group\_id](#output\_resource\_group\_id) | Name of used resource group |
| <a name="output_subscription_id"></a> [subscription\_id](#output\_subscription\_id) | The ID of the current subscription |
<!-- END_TF_DOCS -->
