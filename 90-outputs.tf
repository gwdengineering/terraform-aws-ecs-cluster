output "id" {
  description = "The ECS cluster ID"
  value       = aws_ecs_cluster.this.id
}

output "arn" {
  description = "The ECS cluster ARN"
  value       = aws_ecs_cluster.this.arn
}

output "name" {
  description = "The ECS cluster name"
  value       = aws_ecs_cluster.this.name
}
