variable "environment" {
    type = string
    description = "env type" #optional
    default = "staging"
  
}

variable "storage_disk" {
    type = number
    description = "storage disk size of OS"
    default = 50
}

variable "is_delete" {
    type = bool
    description = "default behavior to OS disk upon vm termination"
    default = true
}