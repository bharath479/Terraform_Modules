variable "bucket_name1" {
    type    = string
    default = "tf-test-bucket1"
}

variable "bucket_name2" {
    type    = string
    default = "tf-test-bucket2"
}

variable "location" {
    type    = string
    default = "US"
}

variable "force_destroy" {
    type    = bool
    default = true
}

resource "google_storage_bucket" "bucket1" {
    name          = var.bucket_name1
    location      = var.location
    force_destroy = var.force_destroy
}

resource "google_storage_bucket" "bucket2" {
    name          = var.bucket_name2
    location      = var.location
    force_destroy = var.force_destroy
}

output "bucket1_name" {
    value = google_storage_bucket.bucket1.name
}

output "bucket2_name" {
    value = google_storage_bucket.bucket2.name
}