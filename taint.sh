#/bin/bash
for  instance in $(terraform state list | grep -i 'google_compute_instance.first-vm-instance'); do
   terraform taint $instance
   done