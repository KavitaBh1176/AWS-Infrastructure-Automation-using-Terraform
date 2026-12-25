# AWS Infrastructure Automation with Terraform

This project uses Terraform to provision AWS networking and a small web server.
The EC2 instance runs Apache and serves a sample page using the startup script
in `userdata.sh`.

## Architecture

- A VPC contains one public subnet and one private subnet.
- The public subnet routes internet traffic through an Internet Gateway.
- A public NAT Gateway with an Elastic IP provides outbound internet access
  for the private subnet.
- An EC2 web instance runs in the public subnet and uses the configured key
  pair and security group.
- Apache is installed and started automatically when the instance launches.

```mermaid
flowchart LR
    Internet --> IGW[Internet Gateway]
    IGW --> PublicRT[Public route table]
    PublicRT --> PublicSubnet[Public subnet]
    PublicSubnet --> EC2[EC2 web server]
    PublicSubnet --> NAT[NAT Gateway with Elastic IP]
    PrivateSubnet[Private subnet] --> PrivateRT[Private route table]
    PrivateRT --> NAT
```

The NAT Gateway is in the public subnet. The private subnet currently has no
EC2 instance.

## AWS resources

- VPC (`10.0.0.0/16`)
- Public subnet (`10.0.1.0/24`, availability zone `ap-south-1a`)
- Private subnet (`10.0.2.0/24`)
- Internet Gateway and public route table
- Elastic IP and public NAT Gateway
- Private route table associated with the private subnet
- Security group allowing SSH and HTTP inbound and all IPv4 outbound traffic
- EC2 key pair and `t3.micro` web instance

## Terraform modules

- `modules/network`: VPC, subnets, gateways, and route tables.
- `modules/security`: instance security group.
- `modules/compute`: EC2 key pair and web instance.

## Project structure

```text
.
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── moved.tf
├── userdata.sh
├── modules/
│   ├── compute/
│   ├── network/
│   └── security/
├── .gitignore
├── .terraform.lock.hcl
└── README.md
```

## Prerequisites

- Terraform 1.1 or later
- AWS CLI and an AWS account with permissions to create these resources
- An SSH public key (`.pub` file) and its matching private key
- An Ubuntu or Debian-based AMI in `ap-south-1` compatible with `t3.micro`

Configure local AWS credentials for the profile used by this project, then
verify that the CLI can authenticate:

```powershell
aws configure --profile terraform
aws sts get-caller-identity --profile terraform
```

Do not put AWS credentials in Terraform files or commit them to GitHub.

## Configure

The defaults are in `variables.tf`. Create a local `terraform.tfvars` file in
the project root to override settings for your machine:

```hcl
ami_id           = "your-ami-id"
public_key_path  = "C:/Users/YourName/.ssh/id_ed25519.pub"
ssh_ingress_cidr = "your-public-ip/32"
```

Replace the example values. Use the path to your **public** `.pub` file, not
your private key. Set the SSH CIDR to your trusted public IPv4 address with
`/32` to allow only that address. `ssh_ingress_cidr` is required and has no
open-to-everyone default, so provide it in your local `terraform.tfvars` before
planning or applying.

`terraform.tfvars`, Terraform state, and `.terraform/` are excluded by
`.gitignore`. Keep the local state file safe: Terraform uses it to track
resources, and it is needed to manage or destroy them from this working copy.
Commit `.terraform.lock.hcl` so Terraform can use the selected provider version.

## Deploy

Run these commands in PowerShell from the project directory:

```powershell
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Review the plan before creating anything. If it looks right, provision the
resources with:

```powershell
terraform apply
```

After the apply completes, get the instance IP and open the sample page:

```powershell
terraform output -raw instance_public_ip
```

Visit `http://<instance-public-ip>` in a browser. The instance AMI must support
the `apt-get` commands in `userdata.sh`.

## Security and cost notes

- HTTP is open to IPv4 addresses so the sample website can be reached.
- Restrict SSH to your own trusted IP using `ssh_ingress_cidr` in the local
  `terraform.tfvars` file.
- Never commit private SSH keys, AWS credentials, `terraform.tfvars`, or state.
- EC2, NAT Gateway, and public IPv4 resources can incur AWS charges. Check your
  account's current pricing and remove resources when they are no longer needed.

## Outputs

Terraform reports the VPC ID, subnet IDs, NAT public IP, security group ID,
EC2 instance ID and public IP, and key pair name.

## Clean up

When finished, run this from the same project directory and Terraform state:

```powershell
terraform destroy
```

Review the destroy plan before confirming. Do not delete the state file until
Terraform has finished managing the resources.