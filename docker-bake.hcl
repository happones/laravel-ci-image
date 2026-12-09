# Local and CI builds of every image: `docker buildx bake` (all), or
# `docker buildx bake php84` / `docker buildx bake php84-browser`.

variable "IMAGE" {
  default = "happones/laravel-ci-image"
}

variable "NODE_VERSION" {
  default = "24"
}

variable "PLATFORMS" {
  default = "linux/amd64,linux/arm64"
}

group "default" {
  targets = ["image"]
}

target "image" {
  name       = "php${replace(php, ".", "")}${variant == "base" ? "" : "-${variant}"}"
  matrix = {
    php     = ["8.3", "8.4", "8.5"]
    variant = ["base", "browser"]
  }
  context    = "."
  dockerfile = "Dockerfile"
  target     = variant
  args = {
    PHP_VERSION  = php
    NODE_VERSION = NODE_VERSION
  }
  tags      = ["${IMAGE}:${php}${variant == "base" ? "" : "-${variant}"}"]
  platforms = split(",", PLATFORMS)
}
