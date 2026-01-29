# Azure location
location = "East US"

# VNet CIDR (AWS VPC equivalent)
vpc_cidr = "10.0.0.0/16"

# Public subnets
public_subnets = [
  "10.0.1.0/24",
  "10.0.2.0/24"
]

# Private subnets
# private_subnets = [
#   "10.0.11.0/24",
#   "10.0.12.0/24"
# ]

# VM configuration
vm_size        = "Standard_B1s"
admin_username = "ritik"
admin_password = "Rrpati@23"  # ❗ use Key Vault in prod

# Database
db_name     = "bankingdb"
db_username = "ritikk"
db_password = "Rrpati@23"
