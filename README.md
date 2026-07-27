# aws-ecs-cluster

Creates one ECS cluster with a Container Insights setting. Capacity providers,
services, and task definitions are left to the caller.

## Usage

```hcl
module "platform_cluster" {
  source = "git::https://gitlab.com/dalziel-engineering/automation/iac/modules/aws-ecs-cluster.git?ref=v0.1.0"

  name = "platform"

  tags = {
    Environment = "production"
  }
}
```

With Container Insights on the cheaper tier:

```hcl
module "sandbox_cluster" {
  source = "git::https://gitlab.com/dalziel-engineering/automation/iac/modules/aws-ecs-cluster.git?ref=v0.1.0"

  name               = "sandbox"
  container_insights = "enabled"
}
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.10.0, < 2.0.0 |
| aws | ~> 6.0 |

## Providers

| Name | Version |
|------|---------|
| aws | ~> 6.0 |

## Modules

No modules.

## Resources

- [`aws_ecs_cluster.this`](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ecs_cluster)

## Data Sources

This module reads no data sources.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| container_insights | Argument to provide for configuring Container Insights | `string` | `"enhanced"` | no |
| name | ECS cluster name | `string` | n/a | yes |
| tags | Tags to apply to the ECS resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| arn | The ECS cluster ARN |
| id | The ECS cluster ID |
| name | The ECS cluster name |
<!-- END_TF_DOCS -->

## Behaviour

- The cluster always carries a `containerInsights` setting. There is no way to
  leave it unset and inherit the account default.
- `container_insights` defaults to `enhanced`, which is the most expensive of
  the three tiers. A caller that omits the input is opted in to it. Pass
  `enabled` for the standard tier or `disabled` to turn it off.
- `name` forces replacement. Changing it destroys the cluster and creates a new
  one, which fails while any service still refers to the old cluster.
- The module sets `Name` to the cluster name. Everything else in `tags` is
  passed through as given, and a caller setting `Name` overrides it.

## Limitations

- One cluster per module call.
- No capacity providers are associated. Fargate, Fargate Spot, and Auto Scaling
  group providers need a separate `aws_ecs_cluster_capacity_providers` resource,
  and a service created against this cluster has no default provider strategy
  until one exists.
- The `configuration` block is not exposed, so ECS Exec logging and its KMS key
  stay at the AWS defaults.
- Service Connect defaults are not exposed.
- Destroying the cluster fails while it still holds services or registered
  container instances. Remove those first.

## Examples

This module ships no `example/` directory. See [Usage](#usage) above.
