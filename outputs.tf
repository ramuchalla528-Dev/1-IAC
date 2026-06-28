output "instance_ip" {
    value = {
        for instance in google_compute_instance.first-vm-instance :
         instance.name =>{
            public_ip = instance.network_interface.0.access_config[0].nat_ip
            private_ip = instance.network_interface[0].network_ip         }


    }
  
}
#value = google_compute_instance.first-vm-instance["ansible"].network_interface.0.access_config[0].nat_ip

output "ansible_instance_public_ip" {
value = google_compute_instance.first-vm-instance["ansible"].network_interface.0.access_config[0].nat_ip

}

output "jenkins_master_instance_public_ip" {
    value = google_compute_instance.first-vm-instance["jenkins-master"].network_interface.0.access_config[0].nat_ip
  
}
output "jenkins_slave_instance_public_ip" {
    value = google_compute_instance.first-vm-instance["jenkins-slave"].network_interface.0.access_config[0].nat_ip
  
}

//outputs to provide ssh command 

output "ansible_ssh_command" {
    value = "To connect to ansible machine use this CMND : ssh -i id_rsa ${var.vm_user}@${google_compute_instance.first-vm-instance["ansible"].network_interface.0.access_config[0].nat_ip}"
  
}