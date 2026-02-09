terraform {
  required_version = ">= 1.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.18"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

# Compute Instance
resource "google_compute_instance" "web" {
  name         = var.instance_name
  machine_type = var.machine_type
  zone         = var.zone

  tags = ["web", "terraform"]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 10
      type  = "pd-standard"
    }
  }

  network_interface {
    network = "default"

    access_config {
      # Ephemeral public IP
    }
  }

  metadata = {
    enable-oslogin = "TRUE"
  }

  metadata_startup_script = <<-EOF
    #!/bin/bash
    apt-get update
    apt-get install -y nginx
    systemctl start nginx
    systemctl enable nginx

    cat <<HTML > /var/www/html/index.html
    <!DOCTYPE html>
    <html>
    <head><title>GCP Terraform Lab</title></head>
    <body style="font-family: Arial; margin: 40px; background: linear-gradient(135deg, #4285f4 0%, #34a853 100%); color: white;">
      <h1>🚀 GCP Compute Instance</h1>
      <p>Deployed with Terraform!</p>
      <p>Instance: $(hostname)</p>
      <p>Zone: ${var.zone}</p>
    </body>
    </html>
    HTML
  EOF

  labels = {
    environment = "learning"
    managed_by  = "terraform"
  }

  scheduling {
    preemptible                 = false
    automatic_restart           = true
    on_host_maintenance        = "MIGRATE"
  }

  shielded_instance_config {
    enable_secure_boot          = true
    enable_vtpm                 = true
    enable_integrity_monitoring = true
  }
}

# Firewall Rule for HTTP
resource "google_compute_firewall" "allow_http" {
  name    = "${var.instance_name}-allow-http"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["web"]
}

# Firewall Rule for SSH
resource "google_compute_firewall" "allow_ssh" {
  name    = "${var.instance_name}-allow-ssh"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = [var.allowed_ssh_cidr]
  target_tags   = ["web"]
}
