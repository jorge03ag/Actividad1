resource "google_storage_bucket" "generador_buckets" {
  name          = "bucket-terraform-10122026"
  project       = "qwiklabs-gcp-03-e6dace7cf642"
  location      = "US"
  force_destroy = var.force-destroy
  storage_class = var.clase
}

resource "google_bigquery_dataset" "raw" {
  dataset_id                 = "raw"
  project                    = var.project_id
  friendly_name              = "Raw Data"
  description                = "Capa de datos crudos"
  location                   = "US"
  delete_contents_on_destroy = true
}

resource "google_bigquery_dataset" "data_foundation" {
  dataset_id                 = "data_foundation"
  project                    = var.project_id
  friendly_name              = "Data Foundation"
  description                = "Capa de datos limpios y modelados"
  location                   = "US"
  delete_contents_on_destroy = true
}