variable "prefix" {
  type        = string
  description = "prefix all resource name"
  default     = "HDInsight"
}

variable "suffix" {
  type        = string
  description = "suffix all resource name"
  default     = "test"
}

variable "env" {
  type        = string
  description = "Environment name like dev/test/prod/etc., to load require configuration values from conf/env folder, set value using export env=\"dev\""
  default     = ""
}

# Variables for HDI on AKS resources
variable "location_name" {
  type        = string
  description = "location/region name"
  default     = "westeurope"
}

variable "rg_name" {
  type        = string
  description = "resource group name for the HDI on AKS"
  default     = ""
}

variable "create_rg_for_pool_flag" {
  type        = bool
  description = "Flag to indicate to create a resource group or not for the HDInsight on AKS"
  default     = ""
}

variable "hdi_on_aks_pool_name" {
  type        = string
  description = "Pool name for HDI on AKS, use HDInsight on AKS documentation for the naming rules"
  default     = "HDInsight"
}

variable "managed_resource_group_name" {
  type        = string
  description = "Provide a name for managed resource group. It holds ancillary resources created by HDInsight on AKS."
  default     = "HDInsight"
}

# VNet name - pass empty value from tfvars if you don't want to create pool in VNet
variable "vnet_name" {
  type        = string
  description = "VNet name"
  default     = "HDInsight-VNET"
}

# would you like to use existing VNet or create a new one. In both case it will use vnet_name
# if vnet_name is empty the network module will be skipped
variable "create_vnet_flag" {
  type        = bool
  description = "create vnet or not, if it is existing then false (0) else true (1)"
  default     = false
}

variable "vnet_rg_name" {
  type        = string
  description = "VNet resource group name, where VNet should be created or exist"
  default     = ""
}

# Subnet name - pass empty value from tfvars if you don't want to create pool in VNet
variable "subnet_name" {
  type        = string
  description = "Subnet name"
  default     = ""
}

# would you like to use existing Subnet or create a new one. In both case it will use subnet_name
# if subnet_name is empty the network module will be skipped
variable "create_subnet_flag" {
  type        = bool
  description = "create subnet or not, if it is existing then false (0) else true (1)"
  default     = false
}

variable "pool_version" {
  type        = string
  description = "The version of the Azure HDInsight on AKS cluster pool to create."
  default     = "1.0"
}

variable "pool_node_vm_size" {
  type        = string
  description = "VM SKU selected for the cluster pool."
  default     = ""
}

# storage and identity

variable "user_assigned_identity_name" {
  type        = string
  description = "user assigned identity used for the cluster"
  default     = ""
}

variable "create_user_assigned_identity_flag" {
  type        = bool
  description = "create or use existing user assigned identity (user_assigned_identity_name)"
  default     = ""
}

variable "storage_name" {
  type        = string
  description = "the storage account to associate with the cluster"
  default     = ""
}

variable "create_storage_flag" {
  type        = bool
  description = "should use existing storage or create a new one"
  default     = ""
}

variable "cluster_version" {
  type        = string
  description = "Cluster version"
  default     = "1.0.6"
}