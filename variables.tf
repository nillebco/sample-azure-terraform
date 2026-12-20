variable "allowed_ip_ranges" {
  description = "Public IPs or CIDR ranges allowed to reach the storage account (e.g. your own IP: curl -s ifconfig.me). Private ranges are not accepted by Azure."
  type        = list(string)
  default     = []
}
