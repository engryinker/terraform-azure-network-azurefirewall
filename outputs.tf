output "firewall_policies" {
  description = "Map (same keys as var.firewall_policies) of every output from each Firewall policies created -- see upstream module docs for the full shape."
  value       = module.firewall_policy
}

output "firewalls" {
  description = "Map (same keys as var.firewalls) of every output from each Azure Firewalls created -- see upstream module docs for the full shape."
  value       = module.firewall
}

output "names" {
  description = "Name of every resource created by this module call, per input map and key: the generated org-standard name, or with name_override = true the entry's own name."
  value = {
    firewall_policies = local.firewall_policies_names
    firewalls         = local.firewalls_names
  }

  precondition {
    condition     = length(distinct(values(local.firewall_policies_names))) == length(local.firewall_policies_names)
    error_message = "Several entries of var.firewall_policies resolve to the same name. Give them distinct `instance` (or `workload`) values, or set name_override = true and name them yourself."
  }

  precondition {
    condition     = length(distinct(values(local.firewalls_names))) == length(local.firewalls_names)
    error_message = "Several entries of var.firewalls resolve to the same name. Give them distinct `instance` (or `workload`) values, or set name_override = true and name them yourself."
  }

  precondition {
    condition     = length(local.name_override_errors) == 0
    error_message = var.name_override ? "name_override = true takes every name as given, but these entries have none: ${join(", ", local.name_override_errors)}." : "name_override = false generates every name with terraform-azure-naming, but these entries set one: ${join(", ", local.name_override_errors)}. Remove it, or set name_override = true to use your own names."
  }
}
