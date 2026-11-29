# TravelMemory — MERN Deployment on AWS using Terraform & Ansible

## Project Overview

TravelMemory is a full-stack MERN application deployed on AWS using **Infrastructure as Code (IaC)** and configuration management.

This project automates AWS infrastructure provisioning using Terraform and application/server configuration using Ansible. The application is deployed across a public web server and a private database server, following a basic secure cloud architecture.

The goal is to demonstrate cloud infrastructure automation, networking, server configuration, application deployment, and validation of a production-style deployment workflow.

## Objectives

- Provision AWS infrastructure using Terraform.
- Create a custom VPC with public and private subnets.
- Configure Internet Gateway, NAT Gateway, route tables, and security groups.
- Deploy separate EC2 instances for web and database workloads.
- Configure servers automatically using Ansible.
- Deploy the MERN application.
- Host the frontend using Nginx.
- Run the Node.js backend using PM2.
- Deploy MongoDB on a private EC2 instance.
- Validate application connectivity and health.

---

## Architecture

```mermaid
flowchart TD
    A[User / Web Browser] --> B[Internet]
    B --> C[Internet Gateway]
    C --> D[Public Subnet]
    D --> E[Web EC2 - Ubuntu]
    E --> F[Nginx]
    F --> G[React Frontend]
    F --> H[Node.js Backend - PM2]
    H --> I[Private Subnet]
    I --> J[DB EC2 - Ubuntu]
    J --> K[MongoDB]
    L[Terraform] --> M[AWS Infrastructure]
    N[Ansible] --> E
    N --> J
```

### Application Flow

1. A user accesses the application through the Web EC2 public IP.
2. Nginx serves the React frontend.
3. Nginx reverse-proxies API requests to the Node.js backend.
4. The backend communicates with MongoDB on the private DB EC2 instance.
5. The database is not exposed directly to the public internet.

---

## AWS Infrastructure

| Resource | Configuration |
|---|---|
| Cloud Provider | AWS |
| Region | us-east-1 |
| VPC | 10.0.0.0/16 |
| Public Subnet | 10.0.1.0/24 |
| Private Subnet | 10.0.2.0/24 |
| Web Server | Ubuntu EC2 |
| Database Server | Ubuntu EC2 |
| Web Server | Nginx |
| Backend Runtime | Node.js |
| Process Manager | PM2 |
| Database | MongoDB |
| Infrastructure Automation | Terraform |
| Configuration Management | Ansible |

### Network Design

- **Public Subnet:** Hosts the Web EC2 instance, accessible through the internet.
- **Private Subnet:** Hosts the Database EC2 instance, without direct public access.
- **Internet Gateway:** Enables internet connectivity for public resources.
- **NAT Gateway:** Allows private subnet resources to access the internet for outbound traffic.
- **Route Tables:** Control traffic routing between subnets and internet gateways.
- **Security Groups:** Restrict traffic to required ports and sources.

### Security

- Database EC2 is deployed in a private subnet.
- MongoDB port 27017 is allowed only from the Web Server security group.
- SSH access is restricted through security group rules.
- Application environment variables are stored in an ignored `.env` file.
- SSH private keys are not committed to GitHub.
- Terraform state files and local provider files are excluded from version control.

---

## Technology Stack

| Technology | Purpose |
|---|---|
| MongoDB | NoSQL database |
| Express.js | Backend API framework |
| React.js | Frontend UI |
| Node.js | Backend runtime |
| AWS EC2 | Virtual servers |
| Amazon VPC | Network isolation |
| Terraform | Infrastructure provisioning |
| Ansible | Configuration and deployment automation |
| Nginx | Web server and reverse proxy |
| PM2 | Node.js process management |
| Git & GitHub | Source control |

---

## Repository Structure

```text
TravelMemory-Terraform-Ansible/
│
├── ansible/
│   ├── inventory.ini
│   └── playbooks/
│       └── deploy.yml
│
├── backend/
│   └── TravelMemory backend application
│
├── frontend/
│   └── TravelMemory React application
│
├── terraform/
│   ├── ami.tf
│   ├── ec2.tf
│   ├── iam.tf
│   ├── igw.tf
│   ├── nat.tf
│   ├── outputs.tf
│   ├── provider.tf
│   ├── route-tables.tf
│   ├── security-groups.tf
│   ├── subnets.tf
│   ├── variables.tf
│   ├── vpc.tf
│   └── .terraform.lock.hcl
│
├── docs/
│
├── screenshots/
│   ├── ansible-1.png
│   ├── ansible-2.png
│   ├── Application Health Check.png
│   ├── architecture.png
│   ├── EC2 instances.png
│   ├── Home Page.png
│   ├── Security groups.png
│   ├── SG-db.png
│   ├── SG-Web.png
│   ├── Terraform deploymemt-1.png
│   ├── Terraform deploymemt-2.png
│   ├── VPC & Networking.png
│   └── VPC.png
│
├── .gitignore
└── README.md
```

---

## Deployment Process

### Phase 1 — Infrastructure Provisioning with Terraform

Terraform was used to automate the creation of AWS infrastructure.

Infrastructure components include:

- VPC
- Public and private subnets
- Internet Gateway
- NAT Gateway
- Route tables and associations
- Security groups
- IAM roles and instance profiles
- Web EC2 instance
- Database EC2 instance

#### Terraform commands

```bash
cd terraform

terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

Terraform creates and manages the AWS infrastructure based on the configuration files.

---

### Phase 2 — Server Configuration with Ansible

Ansible automates configuration of the EC2 instances.

The playbook performs tasks such as:

- Installing required packages.
- Installing Node.js and npm.
- Installing Nginx.
- Installing PM2.
- Configuring MongoDB on the database server.
- Deploying backend application files.
- Installing backend dependencies.
- Configuring environment variables.
- Running the backend using PM2.
- Installing frontend dependencies.
- Building the React application.
- Publishing the frontend build to the Nginx web directory.
- Configuring Nginx reverse proxy routes.
- Restarting and enabling services.

#### Verify Ansible connectivity

```bash
ansible all -i ansible/inventory.ini -m ping
```

#### Deploy the application

```bash
ansible-playbook -i ansible/inventory.ini ansible/playbooks/deploy.yml
```

---

### Phase 3 — Application Deployment

The application consists of three primary components:

**Frontend**
- React application.
- Built for production using npm.
- Served through Nginx.

**Backend**
- Node.js and Express API.
- Managed using PM2.
- Accessible through Nginx reverse proxy.

**Database**
- MongoDB hosted on a separate EC2 instance.
- Located in the private subnet.
- Backend communicates with MongoDB through the private IP address.

---

## Application Access

The deployed TravelMemory application:

**Website:** http://32.202.163.74

> Note: The EC2 public IP may change if the instance is stopped and started unless an Elastic IP is associated.

---

## Validation and Testing

The deployment was validated using the following checks:

### 1. EC2 Status

- Web EC2 instance running.
- DB EC2 instance running.
- AWS instance status checks passed.

### 2. Ansible Connectivity

Both EC2 hosts were successfully reachable through Ansible.

### 3. Application Homepage

The React frontend was successfully loaded in the browser.

### 4. Backend Health Check

Endpoint:

```bash
curl http://32.202.163.74/health
```

Expected response:

```json
{
  "status": "ok",
  "db": "connected"
}
```

This confirms that the backend is responding and the MongoDB connection is established.

<<<<<<< HEAD



Step 15 — Create the Ansible deployment playbook
Run this in WSL from the project root. It creates ansible/playbooks/deploy.yml.

Copy and run this entire block:

python3 - <<'PY'
from pathlib import Path

p = Path("ansible/playbooks/deploy.yml")
s = p.read_text()

marker = "    - name: Build React frontend\n"
new_task = """    - name: Install frontend dependencies
      command: npm install
      args:
        chdir: /opt/travelmemory/frontend

"""

if "Install frontend dependencies" not in s:
    s = s.replace(marker, new_task + marker)

p.write_text(s)
print("Frontend dependency installation task added.")
PY

-------------------------- 


Notes:
Important correction before running it: your security group exposes the website on port 80, not necessarily backend port 3001. We should avoid requiring a publicly open 3001 port.

The frontend will call http://13.220.0.83, and Nginx will proxy API requests internally to port 3001. This is safer and avoids opening an extra port.

------------------------ 

Step 15B — Verify the configuration
Run:
grep -A38 "Configure Nginx" ansible/playbooks/deploy.yml


<img width="788" height="401" alt="image" src="https://github.com/user-attachments/assets/b19dc76e-633b-427e-bd6d-756cd8a09bf7" />


run the syntax check:
ansible-playbook -i ansible/inventory.ini ansible/playbooks/deploy.yml --syntax-check


<img width="818" height="328" alt="image" src="https://github.com/user-attachments/assets/8bce4f58-4365-46c5-a0d2-cd6713aa2a75" />


--------------------- 

Notes:
The Nginx proxy configuration is now correctly in place, and the Ansible syntax check passed.

The deprecation warning for apt_repository is harmless for this assignment—it is not an error and won't prevent deployment.

----------------------------- 

Step 1 — Check SSH connectivity
Run this in your WSL terminal:
ssh webserver



<img width="473" height="32" alt="image" src="https://github.com/user-attachments/assets/cd6f75a9-d978-400d-aed5-197ba489eb8b" />


Step 1 — Start both EC2 instances

In the AWS Console:
1. Go to EC2 → Instances.
2. Select both instances:
   - Web Server — public IP 13.220.0.83
   - DB Server — private IP 10.0.2.80
3. Click Instance state → Start instance.
4. Wait until both show Running.
5. Wait for the Status checks to show 2/2 checks passed.


<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/125c9783-36cf-4f16-9d46-5393eadebd42" />


Check if the Public IPv4 address is changed:
In AWS EC2:
1. Click TravelMemory-Web-Server.
2. Click the Details tab (or view the instance details pane).
3. Find Public IPv4 address.

<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/2ff84b53-d471-49c0-9fc1-bfe6c763c40a" />



It is changed.
New Public IPv4 is: 32.202.163.74


Update SSH to the new IP
In your WSL terminal, run:
nano ~/.ssh/config

Find the Host webserver section and change:
HostName 13.220.0.83


to:
HostName 32.202.163.74


Keep the rest of the configuration unchanged. Save with Ctrl+O, Enter, and exit with Ctrl+X.


Then test:
ssh webserver

<img width="463" height="332" alt="image" src="https://github.com/user-attachments/assets/60372358-4214-4367-a3c7-f39c8b91f90a" />


-------------------------------- 

. Exit the EC2 server
At the ubuntu@ip-10-0-1-218 prompt, type:
exit

Once you're back at your WSL project prompt, run this command to update the old public IP in our project configuration:
sed -i 's/13.220.0.83/32.202.163.74/g' backend/.env ansible/playbooks/deploy.yml

This updates the backend environment and frontend build configuration to use the new IP.

Run: 
grep -n "32.202.163.74" backend/.env ansible/playbooks/deploy.yml

<img width="744" height="62" alt="image" src="https://github.com/user-attachments/assets/e952a1aa-bde4-4314-b29c-0b9439fcff78" />

. Verify the playbook
Run:
ansible-playbook -i ansible/inventory.ini ansible/playbooks/deploy.yml --syntax-check

<img width="875" height="226" alt="image" src="https://github.com/user-attachments/assets/4399adc1-980e-4bb0-ba46-3318d8640dd7" /> 

------------------------------------------------------------------ 

The apt_repository deprecation warning is harmless; no playbook errors.

Run the deployment again
Execute:
ansible-playbook -i ansible/inventory.ini ansible/playbooks/deploy.yml 

<img width="951" height="486" alt="image" src="https://github.com/user-attachments/assets/43f683a1-72b8-45bf-9bdf-73e917dc157e" /> 



<img width="957" height="425" alt="image" src="https://github.com/user-attachments/assets/58f2632f-2c0f-4be1-ba24-cba57774ff99" />




our Ansible deployment has successfully completed without any failures. 

---------------------------------------------------- 
Phase 4 completed.

Notes:
Deployment successful
Both hosts: 0 failed · 0 unreachable

. MongoDB installed & started
. Backend deployed & dependencies installed
. PM2 started backend
. Frontend dependencies installed
. React production build created
. Build published to Nginx
. Nginx configured & restarted  
. The warning about apt_repository is just a deprecation notice. It did not affect deployment.

---------------------------------------------


============================================================== 

Phase 5 — Test the deployed application

============================================= 


Before updating GitHub or writing the final README, let's verify that the application is actually accessible. 

Step 5.1 — Test the website
Open this link in your browser:
TravelMemory website

http://32.202.163.74


<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/56c2a0cc-e668-40fd-aeab-3acd3147d9a7" />


----------------------------- 

Notes:
TravelMemory is live on AWS and the frontend is loading successfully.

The screenshot confirms:
- React frontend loads through Nginx.
- The TravelMemory homepage is rendered.
- Public HTTP access works.
- The production build was deployed successfully.
- 
The empty “No memories yet” section is normal for a fresh database—it means there are no travel records displayed yet, not necessarily an application failure.

------------------------------------------------------ 

Phase 5 — Application testing
Before moving to the README, let's verify the backend too.
Step 5.1 — Test backend health
In your WSL terminal (project directory), run:
curl http://32.202.163.74/health


<img width="561" height="27" alt="image" src="https://github.com/user-attachments/assets/3b48f7c6-1eb2-4cd6-ba1f-989456ed5fad" />



This confirms both:
- Backend API is responding through the public IP and Nginx proxy.
- MongoDB connectivity is working — the backend reports db: connected.
Your MERN deployment is now working end-to-end at the infrastructure/backend connection level.

-------------------------------------------------- 

Notes:
Phase 5 — Final validation results
Frontend
React homepage loads in browser.

Backend
Health endpoint returns status: ok.

Database
Backend confirms db: connected.

Networking
Public HTTP and reverse proxy are functioning.

------------------------------------------------------------- 

================================================================= 

Phase 6 — Update GitHub repository and README

=============================================================== 


First step: Let's check which files are changed and whether anything needs to be added to Git.

Run:
git status


<img width="860" height="166" alt="image" src="https://github.com/user-attachments/assets/ac5a5a44-b130-42da-81f7-76d0fd626fa0" />



Phase 6.1 — Security check before GitHub
Run this command from your project root:
cat .gitignore 

<img width="651" height="365" alt="image" src="https://github.com/user-attachments/assets/522a34de-ce9e-4652-81f0-d864a9896b71" />


<img width="424" height="348" alt="image" src="https://github.com/user-attachments/assets/02be1971-586f-42cf-8ab8-d4a561e7d324" />



-------------------------------- 

Step 6.2 — Add additional exclusions

Run this command to append the missing protections:
cat >> .gitignore <<'EOF'

# Terraform sensitive/local files
terraform.tfstate.backup
crash.log
crash.*.log

# SSH keys and credentials
id_rsa
id_rsa.pub
authorized_keys

# Ansible generated files
*.retry

# Python cache
__pycache__/
*.pyc
EOF

--------------------------------- 


<img width="656" height="213" alt="image" src="https://github.com/user-attachments/assets/4bdda988-6219-4662-a651-7424ca39c10a" />


----------------------- 

Then verify the end of the file:
tail -20 .gitignore


<img width="764" height="236" alt="image" src="https://github.com/user-attachments/assets/8ffc6c9f-018e-4618-bd53-d9441869e981" />

.gitignore is updated and verified. 

------------------------------------------ 

Phase 6.3 — Review files before committing
We should ensure the Terraform and Ansible folders don't contain any generated state or secret files that could be pushed.

Run this command:
find terraform ansible -type f


<img width="776" height="230" alt="image" src="https://github.com/user-attachments/assets/5557bb8a-316f-482b-bd2c-242113225574" />

--------------------------------------------- 

Your Terraform directory contains:
- .terraform/ — downloaded provider binaries (local cache)
- terraform/terraform.tfstate — records your actual AWS infrastructure state
Both are correctly covered by .gitignore, but we should verify Git is ignoring them before staging.

------------------------------------------------------------------- 

Step 6.4 — Verify sensitive files are ignored
Run this exact command:
git check-ignore terraform/.terraform terraform/terraform.tfstate


<img width="725" height="32" alt="image" src="https://github.com/user-attachments/assets/f5c563e2-6bb0-4cb4-b671-58ee5f2e8c46" />

Both Terraform local files are correctly ignored by Git.

------------------------------------------- 

Then check that your Terraform lock file is not ignored (we want it committed):
git check-ignore terraform/.terraform.lock.hcl


<img width="731" height="116" alt="image" src="https://github.com/user-attachments/assets/d6308862-d8ee-4d1e-8f29-21c0ec8acfce" /> 

No output means terraform/.terraform.lock.hcl is not ignored, so Git can track it.

-------------------------------- 

Your Git protection is now working correctly:
File	                            Git status
terraform/.terraform/	            Ignored 
terraform/terraform.tfstate	      Ignored 
terraform/.terraform.lock.hcl	    Trackable 
Terraform .tf files	              Trackable 
Ansible files	                    Trackable 


================================================================ 










=======
---

## Screenshots & Deployment Evidence

### AWS VPC and Networking

![VPC](screenshots/VPC.png)

![VPC Networking](screenshots/VPC%20%26%20Networking.png)

### EC2 Instances

![EC2 Instances](screenshots/EC2%20instances.png)

### Security Groups

![Security Groups](screenshots/Security%20groups.png)

![Web Security Group](screenshots/SG-Web.png)

![DB Security Group](screenshots/SG-db.png)

### Terraform Infrastructure Provisioning

![Terraform Deployment 1](screenshots/Terraform%20deploymemt-1.png)

![Terraform Deployment 2](screenshots/Terraform%20deploymemt-2.png)

### Ansible Deployment

![Ansible Deployment 1](screenshots/ansible-1.png)

![Ansible Deployment 2](screenshots/ansible-2.png)

### TravelMemory Application

![TravelMemory Homepage](screenshots/Home%20Page.png)

### Application Health Check

![Health Check](screenshots/Application%20Health%20Check.png)

### Architecture

![Architecture](screenshots/architecture.png)

---

## Prerequisites

Before deploying this project, ensure the following tools are available:

- AWS Account
- AWS CLI
- Terraform
- Ansible
- Git
- SSH key pair
- Access to the TravelMemory source code

Configure AWS credentials before running Terraform.

---

## Cleanup

To avoid unnecessary AWS charges, destroy the resources when they are no longer required.

```bash
cd terraform
terraform destroy
```

Review the proposed resources carefully before confirming destruction.

> AWS resources such as NAT Gateways and EC2 instances may incur charges while running.

---

## Learning Outcomes

Through this project, I gained hands-on experience with:

- Infrastructure as Code using Terraform.
- AWS VPC and subnet design.
- Public and private cloud architecture.
- EC2 provisioning and administration.
- IAM roles and permissions.
- Security group configuration.
- NAT and Internet Gateway networking.
- Ansible automation and playbooks.
- MERN application deployment.
- Nginx reverse proxy configuration.
- Node.js process management using PM2.
- MongoDB connectivity in a private network.
- Deployment troubleshooting and validation.

---

## Author

**Cloud & DevOps Project**

Built as a hands-on project to practice AWS cloud infrastructure provisioning, automation, configuration management, and MERN application deployment.
>>>>>>> fc79d4c (Deploy TravelMemory using Terraform and Ansible on AWS)
