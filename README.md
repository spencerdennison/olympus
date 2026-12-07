# olympus

Configuration for my workstations.

## Table of Contents   

* [Pre-Installation](#pre-installation)
* [Installation](#installation)
* [Post-Installation](#post-installation)

## Pre-Installation

- Install Arch on workstation

## Installation

Clone repository

```bash
git clone https://github.com/spencerdennison/olympus.git
```

Change directory to olympus

```bash
cd olympus
```

Install prerequisites

```bash
./scripts/prerequisites.sh
```

Run Ansible playbooks

```bash
./scripts/provision.sh
```

## Post-Installation

Generate SSH keys

```bash
./scripts/ssh-gen.sh
```

Copy SSH key to zeus

```bash
./scripts/ssh-copy.sh
```

- Add Git key to GitHub after web browser is installed

Reboot system

```bash
sudo reboot
```
