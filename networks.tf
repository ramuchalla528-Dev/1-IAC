#Creating a VPC
resource "google_compute_network" "first-sample-iac" {
    #Created Arguments to build the vpc
    name = var.vpc_name
     auto_create_subnetworks = false
}

#creating sub-nets
resource "google_compute_subnetwork" "first-sample-iac-sub-net1" {
    count = length(var.subnets)
    name = var.subnets[count.index].name
    ip_cidr_range = var.subnets[count.index].ip_cidr_range
    region = var.subnets[count.index].subnet_region
    network = google_compute_network.first-sample-iac.self_link
  
}
#Creating Firewall
#principle of least privilzes

resource "google_compute_firewall" "first-sample-firewall" {
    name = "first-sample-allow-http-ports"
    network = google_compute_network.first-sample-iac.name
 allow {
   protocol = "tcp"
   ports = [ "80","8080","9000","22" ]
 }  
 source_ranges =  var.source_ranges
}

