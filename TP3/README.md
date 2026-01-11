# WebGoat: A deliberately insecure Web Application

Cette application a été créée à partir du compte OWASP WebGoat, vous pouvez retrouver les documents initiaux à [cette addresse](https://github.com/WebGoat/WebGoat "Site github de Webgoat").

Nous avons ajuster les consigne de déploiement pour se focaliser sur des déploiments avec Kubernetes ou Terraform.

[![Build](https://github.com/WebGoat/WebGoat/actions/workflows/build.yml/badge.svg?branch=develop)](https://github.com/WebGoat/WebGoat/actions/workflows/build.yml)
[![java-jdk](https://img.shields.io/badge/java%20jdk-25-green.svg)](https://jdk.java.net/)
[![OWASP Labs](https://img.shields.io/badge/OWASP-Lab%20project-f7b73c.svg)](https://owasp.org/projects/)
[![GitHub release](https://img.shields.io/github/release/WebGoat/WebGoat.svg)](https://github.com/WebGoat/WebGoat/releases/latest)
[![Gitter](https://badges.gitter.im/OWASPWebGoat/community.svg)](https://gitter.im/OWASPWebGoat/community?utm_source=badge&utm_medium=badge&utm_campaign=pr-badge)
[![Discussions](https://img.shields.io/github/discussions/WebGoat/WebGoat)](https://github.com/WebGoat/WebGoat/discussions)
[![Conventional Commits](https://img.shields.io/badge/Conventional%20Commits-1.0.0-%23FE5196?logo=conventionalcommits&logoColor=white)](https://conventionalcommits.org)

# Introduction

Cette application est volontairement vulnérable et devrait être utilisée pour des raisons éducationnelles.

![WebGoat](docs/images/webgoat.png)

# Instructions d'installation:

## 1. Déploient local avec Kubernetes

### Prérequis

* [Installer docker](https://docs.docker.com/engine/install/ "Installer docker ")
* [Installer kubectl](https://kubernetes.io/docs/tasks/tools/install-kubectl-linux/ "Installer kubectl")
* [Installer minikube](https://minikube.sigs.k8s.io/docs/start/?arch=%2Flinux%2Fx86-64%2Fstable%2Fbinary+download "installer minikube")

```shell
# Installer java 25
wget https://download.oracle.com/java/25/latest/jdk-25_linux-x64_bin.deb
sudo apt install ./jdk-25_linux-x64_bin.deb
rm ./jdk-25_linux-x64_bin.deb

# Builder l'application
./mvnw clean install

# Builder le conteneur
docker build -f Dockerfile . -t tp3-log8100/webgoat

# Créer un déploiment et un service Kubernetes
cd IaC/Kubernetes/ && kubectl apply -f webgoat.yaml
# Activer le service
minikube service webgoat

```

## 2. Deployer sur Terraform

* [Installer Azure-CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli-linux?view=azure-cli-latest&pivots=apt "Installer le command line interface d'Azure")
* S'assurer que votre utilisateur a le droit de créer des VMs

```shell
# Se connecter à son compte azure
az login
# Initialiser le dossier
terraform init
# Montrer le plan d'exécution
terraform plan
# Déployer l'architecture
terraform apply -auto-approve
```

## 3. Scanner l'architecture

* [Installer tflint](https://github.com/terraform-linters/tflint "Installer tflint")
* [Installer checkov](https://www.checkov.io/2.Basics/Installing%20Checkov.html "Installer checkov")

```shell
# Installer tflint
curl -s https://raw.githubusercontent.com/terraform-linters/tflint/master/install_linux.sh | bash
# Initialiser et scanner
cd deployment/IaC/Terraform/
tflint --init
tflint

# Installer checkov
pip3 install checkov
# Scanner avec checkov
cd deployment/IaC/Terraform/
checkov -f main.tf
```

## 4. Déployer le cluster avec kubernetes

```shell
cd deployment/Ansible/
# Générer le fichier d'inventaire
./generate_inventory.sh
# Déployer le cluster
ansible-playbook -i inventory.ini deploy_cluster.yml
```
