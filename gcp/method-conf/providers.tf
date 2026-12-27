variable "google_access_token" {
  type      = string
  sensitive = true
  ephemeral = true
}

provider "google" {
  access_token = var.google_access_token
}
