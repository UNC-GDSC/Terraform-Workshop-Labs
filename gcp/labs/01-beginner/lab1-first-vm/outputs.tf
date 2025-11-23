output "instance_name" {
  description = "Name of the instance"
  value       = google_compute_instance.web.name
}

output "instance_external_ip" {
  description = "External IP of the instance"
  value       = google_compute_instance.web.network_interface[0].access_config[0].nat_ip
}

output "instance_url" {
  description = "URL to access the instance"
  value       = "http://${google_compute_instance.web.network_interface[0].access_config[0].nat_ip}"
}

output "ssh_command" {
  description = "Command to SSH into the instance"
  value       = "gcloud compute ssh ${google_compute_instance.web.name} --zone ${var.zone}"
}
