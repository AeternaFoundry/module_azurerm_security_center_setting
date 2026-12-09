resource "azurerm_security_center_setting" "security_center_settings" {
  for_each = var.security_center_settings

  enabled      = each.value.enabled
  setting_name = each.value.setting_name

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

