# aws-ecs-cluster

Creates an ECS cluster.

## Usage

```hcl
module "ecs_cluster" {
  source = "git::https://gitlab.com/dalziel-engineering/automation/iac/modules/aws-ecs-cluster.git?ref=v0.1.0"

  name = # required
}
```

## Requirements

| Name | Version |
|---|---|
| OpenTofu / Terraform | >= 1.10.0, < 2.0.0 |
| AWS provider | ~> 6.0 |

## Resources

- `aws_ecs_cluster.this`

## Inputs

| Name | Description | Type | Required |
|---|---|---|---|
| `name` | ECS cluster name | `string` | yes |
| `container_insights` | Argument to provide for configuring Container Insights | `string` | no |
| `tags` | Tags to apply to the ECS resources | `map(string)` | no |

## Outputs

| Name | Description |
|---|---|
| `id` | The ECS cluster ID |
| `arn` | The ECS cluster ARN |
| `name` | The ECS cluster name |

## Limitations

Provider configuration is supplied by the caller; this module declares its requirements
but configures no provider of its own.
