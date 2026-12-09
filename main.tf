resource "aws_dynamodb_global_table" "dynamodb_global_tables" {
  for_each = var.dynamodb_global_tables

  name   = each.value.name
  region = each.value.region

  dynamic "replica" {
    for_each = each.value.replica
    content {
      region_name = replica.value.region_name
    }
  }

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

