terraform {
  required_providers {
    grafana = {
      source  = "grafana/grafana"
      version = "~> 2.3.0" # or latest version at time of writing
    }
  }
}

provider "grafana" {
  url  = "http://52.208.134.245:3000"
  auth = "admin:admin"  # Update this if you’ve changed the Grafana password
}
