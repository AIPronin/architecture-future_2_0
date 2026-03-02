terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
      version = "~> 0.100.0"  # актуальная версия на момент написания
    }
  }
  required_version = ">= 0.13"
}

provider "yandex" {
  token     = var.yc_token
  cloud_id  = var.yc_cloud_id
  folder_id = var.yc_folder_id
  zone      = var.zone
}

# Получаем последний образ Ubuntu 20.04 LTS
data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2004-lts"
}

# Создаём сеть
resource "yandex_vpc_network" "network" {
  name = "${var.instance_name}-network"
}

# Создаём подсеть в указанной зоне
resource "yandex_vpc_subnet" "subnet" {
  name           = "${var.instance_name}-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.network.id
  v4_cidr_blocks = [var.subnet_cidr]
}

# Дополнительный диск для данных
resource "yandex_compute_disk" "additional" {
  name     = "${var.instance_name}-disk"
  type     = "network-hdd"
  zone     = var.zone
  size     = var.disk_size
  image_id = ""  # пусто, будет пустой диск
}

# Виртуальная машина
resource "yandex_compute_instance" "vm" {
  name        = var.instance_name
  zone        = var.zone

  resources {
    cores  = var.instance_cores
    memory = var.instance_memory
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      size     = 20  # загрузочный диск 20 ГБ
      type     = "network-hdd"
    }
  }

  # Подключаем дополнительный диск
  secondary_disk {
    disk_id = yandex_compute_disk.additional.id
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.subnet.id
    nat       = true  # назначает публичный IP
  }


  labels = {
      project     = "future_2_0"
      environment = "dev"
  }
}