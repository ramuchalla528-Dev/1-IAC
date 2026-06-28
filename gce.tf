#Generating SSH key paring 
resource "tls_private_key" "first-vm-key" {
  algorithm ="RSA"
  rsa_bits = 2048
  
}

resource "local_file" "first-vm-key-local" {
  content = tls_private_key.first-vm-key.private_key_pem
  filename = "${path.module}/id_rsa"
  
}

resource "local_file" "first-vm-key-pub" {
  content = tls_private_key.first-vm-key.public_key_openssh
  filename = "${path.module}/id_rsa.pub"
}


# VM Creation

resource "google_compute_instance" "first-vm-instance" {
for_each = var.instances 
name = each.key
machine_type = each.value.instance_type
zone = each.value.zone
boot_disk {
  initialize_params {
    image = data.google_compute_image.ubuntu_image.self_link
    size = each.value.disk_size
    type = "pd-standard"
  }
}
network_interface {
    network = google_compute_network.first-sample-iac.self_link
    subnetwork = each.value.subnet
  access_config {
    //Ephemeral public IP 
  }
}

metadata = {
  ssh-keys = "${var.vm_user}:${tls_private_key.first-vm-key.public_key_openssh}"
}
#connection block to connect to the instance
connection {
  host = self.network_interface[0].access_config[0].nat_ip
  type = "ssh"
  user = var.vm_user
 // password = 
  private_key = tls_private_key.first-vm-key.private_key_pem

}
#Provisioner block to copy local file remote
provisioner "file" {
  source = each.key == "ansible" ? "ansible.sh" : "empty.sh"
  destination = each.key == "ansible" ? "/home/${var.vm_user}/ansible.sh" : "/home/${var.vm_user}/empty.sh"
  
}
provisioner "remote-exec" {

inline = [ 
  each.key == "ansible" ? "chmod +x /home/${var.vm_user}/ansible.sh && /home/${var.vm_user}/ansible.sh" : "echo : 'It not an ansible machine'"
    ]
  
  
}
provisioner "file" {
  source = "${path.module}/id_rsa"
  destination = "/home/${var.vm_user}/ssh-key"
  
}

}

#Data block       image = "projects/ubuntu-os-cloud/global/images/ubuntu-minimal-2604-resolute-amd64-v20260623"

data "google_compute_image" "ubuntu_image" {
    family = "ubuntu-2404-lts-amd64"
    project = "ubuntu-os-cloud"
  
}