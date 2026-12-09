resource "azurerm_netapp_snapshot" "netapp_snapshots" {
  for_each = var.netapp_snapshots

  account_name        = each.value.account_name
  location            = each.value.location
  name                = each.value.name
  pool_name           = each.value.pool_name
  resource_group_name = each.value.resource_group_name
  volume_name         = each.value.volume_name

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}

