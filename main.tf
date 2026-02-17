# get ip address of current host to restrict connections from all other sources
data "http" "my_ip" {
  url = "https://checkip.amazonaws.com/"
}

locals {
  tags = [ "foo"]
  my_ip = chomp(data.http.my_ip.response_body)
}

resource "google_compute_firewall" "this" {
  name    = "allow-http-from-my-ip"
  network = "default"

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }

  source_ranges = [local.my_ip]

  direction = "INGRESS"
  priority  = 1000
}

resource "google_compute_instance" "this" {
  name         = "foo-vm"
  machine_type = "e2-micro"
  zone         = "us-central1-a"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 10
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }

  metadata_startup_script = <<-EOF
    #!/bin/bash
    apt update -y
    apt install -y nginx
    systemctl start nginx
  EOF

  tags = local.tags
}