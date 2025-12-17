# ===================================================================
# Create AVD WorkSpace
# ===================================================================

resource "azurerm_virtual_desktop_workspace" "workspace" {
  name                            = "${var.avd_name}-WorkSpace"
  location                        = var.location
  resource_group_name             = var.rg_name
}

# ===================================================================
# Create AVD HostPool
# ===================================================================

resource "azurerm_virtual_desktop_host_pool" "hostpool" {
  location                          = var.location
  resource_group_name               = var.rg_name
  name                              = "${var.avd_name}-Pool"
  friendly_name                     = "AVD HostPool"
  validate_environment              = true
  start_vm_on_connect               = true
  custom_rdp_properties             = var.customrdppolicy
  type                              = var.hostpool_type
  maximum_sessions_allowed          = var.maximum_sessions
  load_balancer_type                = var.hostpool_lb_type
  personal_desktop_assignment_type  = var.avdpool_assigntype
}

resource "azurerm_virtual_desktop_host_pool_registration_info" "example" {
  hostpool_id     = azurerm_virtual_desktop_host_pool.hostpool.id
  expiration_date = var.avdpool_expiratedate
}


# ===================================================================
# Create AVD Application Group
# ===================================================================

resource "azurerm_virtual_desktop_application_group" "dag" {
  resource_group_name = var.rg_name
  location            = var.location
  host_pool_id        = azurerm_virtual_desktop_host_pool.hostpool.id
  name                = "${var.avd_name}-DAG"
  type                = var.dag_type
  friendly_name       = "Desktop AppGroup"
  depends_on          = [azurerm_virtual_desktop_host_pool.hostpool, azurerm_virtual_desktop_workspace.workspace]
}

# Associate Workspace and DAG
resource "azurerm_virtual_desktop_workspace_application_group_association" "ws-dag" {
  application_group_id = azurerm_virtual_desktop_application_group.dag.id
  workspace_id         = azurerm_virtual_desktop_workspace.workspace.id
}