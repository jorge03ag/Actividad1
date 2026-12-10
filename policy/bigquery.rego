package main

deny[msg] {
  resource := input.resource_changes[_]
  resource.type == "google_bigquery_dataset"
  not resource.change.after.description
  msg := sprintf("El dataset '%v' debe incluir una descripción.", [resource.address])
}

deny[msg] {
  resource := input.resource_changes[_]
  resource.type == "google_bigquery_dataset"
  resource.change.after.location != "US"
  msg := sprintf("El dataset '%v' debe ubicarse en 'US'.", [resource.address])
}
