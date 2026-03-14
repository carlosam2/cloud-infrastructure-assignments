# Ansible Playbook for Sentry Installation

This playbook installs and configures a self-hosted Sentry instance on an Ubuntu EC2 instance.

## Prerequisites

- Execute terraform apply. Review README.md in terraform folder
- Have ansible installed on your machine
- Have the private key for the EC2 instance
- Have the public IP address of the EC2 instance

## Execution

```bash
ansible-playbook -i "<EC2_PUBLIC_IP>," playbook.yml -u ubuntu --private-key <PATH_TO_PRIVATE_KEY>
```

## Files

- `playbook.yml`: Ansible playbook for Sentry installation
- `ansible.cfg`: Ansible configuration file

