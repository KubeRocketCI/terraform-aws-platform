locals {
  tags = merge(
    var.tags,
    {
      "user:tag" = var.platform_name
    },
  )
  cluster_name              = var.platform_name
  cluster_security_group_id = data.aws_security_group.default.id

  # Matches an item that admits every ServiceAccount of the cluster ("*") or of a namespace ("<namespace>:*").
  every_service_account_regex = "^[*]$|:[*?]+$"
}
