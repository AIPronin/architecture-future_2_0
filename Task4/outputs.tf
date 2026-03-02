output "instance_external_ip" {
  description = "Публичный IP-адрес виртуальной машины"
  value       = yandex_compute_instance.vm.network_interface.0.nat_ip_address
}

output "instance_internal_ip" {
  description = "Внутренний IP-адрес виртуальной машины"
  value       = yandex_compute_instance.vm.network_interface.0.ip_address
}

output "instance_id" {
  description = "Идентификатор ВМ"
  value       = yandex_compute_instance.vm.id
}

output "disk_id" {
  description = "Идентификатор дополнительного диска"
  value       = yandex_compute_disk.additional.id
}

output "network_id" {
  description = "Идентификатор сети"
  value       = yandex_vpc_network.network.id
}

output "subnet_id" {
  description = "Идентификатор подсети"
  value       = yandex_vpc_subnet.subnet.id
}