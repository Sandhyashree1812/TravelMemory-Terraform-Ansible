Project: Travel Memory – Automated MERN Application Deployment on AWS using Terraform and Ansible

=================================================================================================  

1. Project architecture

1.1 Overall architecture


<img width="566" height="530" alt="image" src="https://github.com/user-attachments/assets/963b227b-27b6-4550-abd8-ac4474def12b" />


<img width="581" height="481" alt="image" src="https://github.com/user-attachments/assets/bbb59961-21ea-447b-a8b5-99e6b70e2341" />


1.2 Architecture in simple diagram form


                  END USER
                     |
                     |
               Web Browser
                     |
                     | HTTP / HTTPS
                     |
              INTERNET GATEWAY
                     |
                     |
       +------------- AWS VPC -------------+
       |                                   |
       |         10.0.0.0/16               |
       |                                   |
       |   PUBLIC SUBNET                   |
       |   10.0.1.0/24                     |
       |                                   |
       |   +---------------------------+   |
       |   | EC2 - WEB SERVER          |   |
       |   | Ubuntu 24.04               |   |
       |   |                           |   |
       |   | Nginx                     |   |
       |   | React Frontend            |   |
       |   | Node.js + Express         |   |
       |   | PM2                       |   |
       |   +---------------------------+   |
       |                |                  |
       |                | MongoDB          |
       |                | Port 27017       |
       |                |                  |
       |   PRIVATE SUBNET                  |
       |   10.0.2.0/24                     |
       |                |                  |
       |   +---------------------------+   |
       |   | EC2 - DATABASE SERVER     |   |
       |   | Ubuntu 24.04               |   |
       |   |                           |   |
       |   | MongoDB                   |   |
       |   | Database: travelmemory    |   |
       |   +---------------------------+   |
       |                                   |
       |   NAT GATEWAY                     |
       |   Private outbound connectivity   |
       |                                   |
       +-----------------------------------+

          INFRASTRUCTURE AUTOMATION

             Terraform
                 |
                 v
          AWS Infrastructure

             Ansible
                 |
                 v
          Server Configuration
                 |
                 v
          Application Deployment

================================================== 

1.3 How the application works
Let's understand the actual request flow.

imagine a user opens our application in a browser.
1. The user accesses the application, Travelmemory using the public IP of the web server.
2. The React frontend loads.
3. React communicates with the Express backend through HTTP API requests.
4. Express processes those requests.
5. Express connects to MongoDB on a separate EC2 instance in the private subnet.
6. MongoDB stores or retrieves the requested information.
7. The backend returns the response to the frontend.
   
The important DevOps concept here is that infrastructure creation and software configuration are automated separately.
- Terraform creates the infrastructure.
- Ansible configures the infrastructure.
- The application runs on the configured infrastructure.

- ---------------------------------------------------------------- 
AWS architecture:
Using a two-tier EC2 architecture, using one public EC2 instance for the application and one private EC2 instance for MongoDB.
-------------------------------------------------------------------- 

2. Architecture explanation:

Why this architecture?
Component	Why are we using it?
. VPC	Creates an isolated AWS network
. Public subnet	Hosts the application server
. Private subnet	Protects the database server
. Internet Gateway	Enables public subnet internet connectivity
. NAT Gateway	Allows private instances to download updates
. EC2	Provides virtual machines to run the application and database
. Security Groups	Control network access
. IAM Role	Gives EC2 controlled AWS permissions
. Terraform	Automates infrastructure provisioning
. Ansible	Automates server configuration

Important security decision: MongoDB should never be publicly accessible. Port 27017 should only accept connections from the web server's security group.

-------------------------------------- 

3. Tools we will use and why
These are the tools we chose for this project.
Tool	                        Purpose	                              Where we use it
AWS	                  Cloud platform	                              Entire deployment
AWS CLI               	Authenticate and manage AWS	               Local machine
Terraform	            Infrastructure as Code	                     Create VPC, EC2, networking
Ansible	               Configuration management	                  Install and configure software
Ubuntu 24.04	         Server operating system                     	Both EC2 instances
Node.js               	Backend runtime	                           Web EC2
React                  	Frontend	                                    Web EC2
Express.js	            REST API	                                    Web EC2
MongoDB	               Database	                                    Private EC2
Nginx	                  Web server and reverse proxy	               Web EC2
Git	                  Version control	                           Local machine
GitHub	               Store deliverables	                        Repository
SSH	                  Secure server access	                        Local machine to EC2
UFW	                  Host-level firewall	                        EC2 instances

---------------------------------------------------- 

Why Terraform and Ansible together?
Terraform answers: What infrastructure should exist?

For example:
- Create a VPC.
- Create subnets.
- Create security groups.
- Create EC2 instances.
- Create an IAM role.
- Allocate a NAT Gateway.

Ansible answers: What should be installed and configured on that infrastructure?

For example:
- Install Node.js.
- Install MongoDB.
- Clone GitHub repository.
- Install NPM dependencies.
- Configure environment variables.
- Start application services.
- 
This separation is one of the main learning outcomes of the assignment.

-----------------------------------------------------------------  


4. Project phases 
We will divide the assignment into these eight phases.

Project execution plan
8 phases

1. Phase 1 – Local environment and project setup
   Starting now
   - Understand the application repository.
   - Prepare the local working directory.
   - Verify AWS CLI.
   - Verify Terraform.
   - Verify Ansible.
   - Configure AWS authentication.
2. Phase 2 – Terraform configuration
   - Initialize Terraform.
   - Configure AWS provider.
   - Create variables and resource files.
   - Prepare infrastructure configuration.
3. Phase 3 – AWS infrastructure provisioning
   - Create VPC.
   - Create public and private subnets.
   - Create Internet Gateway and NAT Gateway.
   - Create route tables.
   - Create security groups.
   - Create IAM roles.
   - Launch two EC2 instances.
4. Phase 4 – Ansible configuration
   - Configure inventory.
   - Configure SSH.
   - Establish web and database connectivity.
   - Test Ansible ping.
5. Phase 5 – MongoDB deployment
   - Install MongoDB.
   - Configure database networking.
   - Enable authentication.
   - Create database and database user.
6. Phase 6 – MERN application deployment
   - Install Node.js and NPM.
   - Clone TravelMemory.
   - Install backend dependencies.
   - Configure environment variables.
   - Build React frontend.
   - Configure Nginx.
   - Start backend with PM2.
7. Phase 7 – Testing and security
   - Test frontend.
   - Test backend APIs.
   - Test MongoDB connectivity.
   - Verify network security.
   - Verify application persistence.
8. Phase 8 – Documentation and submission
   - Architecture documentation.
   - Terraform and Ansible code.
   - Screenshots.
   - README.
   - Implementation report.
   - GitHub submission.


   -----------------------------------
=========================================================================== 

4. Phase 1 – Local environment and project setup

Objective of Phase 1
Before creating AWS infrastructure, we need to prepare our local development environment.

Our local machine will be the Terraform workstation and Ansible control node.

We will use your existing setup:
- Windows laptop
- WSL2 – Ubuntu 24.04
- VS Code
- PowerShell / Ubuntu terminal
- AWS account
- GitHub
We do not need Docker for this assignment. We will deploy directly on EC2 using Terraform and Ansible.

========================================================================= 

Step 1.1 – Understand the TravelMemory application
Before deploying an application, a DevOps Engineer should inspect the source code.

The repository has this structure: 

TravelMemory/
│
├── backend/
│   ├── index.js
│   ├── package.json
│   └── .env.example
│
├── frontend/
│   ├── package.json
│   ├── public/
│   └── src/
│
├── README.md
├── .gitignore
└── azure-pipelines.yml

============================ 

Let's understand what each directory does.
File/folder	                                          Purpose
backend	                                             Express and Node.js application
backend/index.js	                                    Backend application entry point
backend/package.json	                                 Backend dependencies and scripts
frontend	                                             React application
frontend/src	                                       React components and source code
frontend/package.json	                              Frontend dependencies
README.md	                                          Application instructions

Important application details we have identified:
Configuration	                                       Value
Backend port	                                       3001
Backend database variable	                           MONGO_URI
Frontend backend URL variable	                        REACT_APP_BACKEND_URL
Backend health endpoint	                              /health
Travel memories API	                                 /trip
Image uploads	                                       /uploads/

These details will help us configure Ansible correctly later. 

========================================================== 


Step 1.2 – Open Ubuntu WSL
Open VS Code.

Then open your Ubuntu terminal.

You can also open Ubuntu directly from Windows PowerShell:

Run:
wsl
lsb_release -a
pwd
cd ~
pwd

<img width="571" height="303" alt="image" src="https://github.com/user-attachments/assets/a0b43e4c-7673-4e10-9d42-78f851d75bcc" />

---------------------------------------  

Step 1.3 – Verify the required tools
We need five essential tools.

Run these commands one by one:

1. Git
  Run:
git --version
Purpose: Clone the GitHub repository and manage project changes.

3. AWS CLI
aws --version
Purpose: Connect our local machine to AWS and verify our AWS identity.

3. Terraform
terraform --version
Purpose: Create AWS infrastructure using configuration files.

4. Ansible
ansible --version
Purpose: Configure the EC2 instances.

5. SSH
ssh -V
Purpose: Connect securely to EC2 instances.

<img width="880" height="341" alt="image" src="https://github.com/user-attachments/assets/adcaeec5-d4d1-4964-8de1-a56167a99692" />

---------------------------------- 

2. Step 1 – Install Terraform
We will install Terraform using HashiCorp's official Ubuntu package repository.

Why? Terraform is the main tool we will use to create our AWS infrastructure.

Execute these commands in Ubuntu WSL, one at a time.

1. Update package information
   Run: sudo apt-get update

   <img width="725" height="562" alt="image" src="https://github.com/user-attachments/assets/92630a0c-c343-419b-a83e-7d3e8e03f1cc" />

2. Install prerequisites

We need to repair the package manager before installing Terraform.

Step 1 – Repair dpkg
Run this command in your Ubuntu WSL terminal:
sudo dpkg --configure -a
What does it do?
- Completes previously interrupted package installations.
- Configures packages that were unpacked but not configured.
- Repairs the package manager's pending state.

  <img width="806" height="229" alt="image" src="https://github.com/user-attachments/assets/c19c7cf4-ff7f-4acb-8a23-ef05c2431430" /> 

Step 2 – Update package information
Run: sudo apt-get update

<img width="599" height="134" alt="image" src="https://github.com/user-attachments/assets/d7c8de24-a150-4238-ab37-143b34f14aac" />


Step 3 – Install prerequisites
Run: sudo apt-get install -y gnupg software-properties-common wget

<img width="810" height="361" alt="image" src="https://github.com/user-attachments/assets/2485d7b2-5b36-4086-abf2-f67234a5d7ce" />




Step 4 – Verify package manager health
Run: sudo apt-get check

<img width="415" height="81" alt="image" src="https://github.com/user-attachments/assets/e8f92967-f498-4029-965d-a63b10233f30" /> 

----------------------------- 

Step 1 – Update Ubuntu packages
Run:
sudo apt-get update 

<img width="674" height="158" alt="image" src="https://github.com/user-attachments/assets/38c383d5-3ccc-4103-a4ff-dd78fb694a82" />

--------------------------------------- 

3. Add HashiCorp GPG key
Copy the below code and run:
wget -O- https://apt.releases.hashicorp.com/gpg | \
gpg --dearmor | \
sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null

<img width="880" height="239" alt="image" src="https://github.com/user-attachments/assets/57f1df81-de6b-4a80-bee0-f452e26d8343" />

--------------------------------- 

5. Add the official repository

 Run:  
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(. /etc/os-release && echo "$VERSION_CODENAME") main" | sudo tee /etc/apt/sources.list.d/hashicorp.list


6. Update and install Terraform
   Run:sudo apt-get update

<img width="886" height="236" alt="image" src="https://github.com/user-attachments/assets/0cfe4b98-b62e-43c0-aca2-35b3e2d01ded" />

Run:sudo apt-get install terraform -y

<img width="864" height="337" alt="image" src="https://github.com/user-attachments/assets/36a3add7-9cf7-4d82-bb61-fbd2858b1e4b" />

7. Verify installation
terraform --version

<img width="429" height="81" alt="image" src="https://github.com/user-attachments/assets/f9d753aa-78dc-496f-bbe2-6c57ac314706" />


Phase 1 – Step 2: Verify AWS authentication
Now we need to verify that our local machine can communicate with the correct AWS account.

1. Check AWS configuration
Execute:
Run: aws configure list

<img width="618" height="104" alt="image" src="https://github.com/user-attachments/assets/e131aa46-1399-469c-a6a8-df71ea3afa81" />


3. Verify AWS identity
Execute:
aws sts get-caller-identity

<img width="608" height="95" alt="image" src="https://github.com/user-attachments/assets/981d278e-6c2b-4890-a2cd-3df9ecea9272" />


Run: aws configure get region
<img width="455" height="29" alt="image" src="https://github.com/user-attachments/assets/3837be89-712f-4232-ad82-c9529892f862" />


4. Check your existing project directories
Now let's inspect your home directory.

Execute:
ls -la
git remote -v


<img width="546" height="182" alt="image" src="https://github.com/user-attachments/assets/319a6b87-6f91-4a68-9bf2-640d3df10959" />

5. Check the current project files
Run:
git status
find backend frontend -maxdepth 2 -type f | sort

--------------- 
Notes:
Why are we doing this?
- git status checks whether there are uncommitted changes.
- find shows the application files so we can confirm whether the MERN source code is already present.

  o/p shows that project currently contains:
- Backend: Node.js, Express, MongoDB
- Frontend: React
- GitHub: Connected to the TravelMemory-Terraform-Ansible repository
-------------------------------

Step 6. Review the changes
Run:
git diff --stat

<img width="591" height="385" alt="image" src="https://github.com/user-attachments/assets/03a08429-1f42-4b2b-998b-aa9da506a7db" />


It will show how many files have changed and the approximate size of those changes.

------------- 


Step 7. Check whether the actual code changed

1. Check the real changes, ignoring line-ending differences:
Run:
git -c core.pager=cat diff --ignore-space-at-eol --stat

2. Check the important configuration files:
 Run:
git -c core.pager=cat diff --ignore-space-at-eol -- backend/package.json frontend/package.json backend/.env.example frontend/.env.example

<img width="802" height="64" alt="image" src="https://github.com/user-attachments/assets/0d313dce-d9a8-4b32-95ff-cf996e3cd97e" /> 

Step 8. Protect the current repository
Before creating infrastructure files, let's ensure Git is configured to handle Windows and Linux line endings consistently.

Run:
git config core.autocrlf input
git config core.safecrlf warn
git status --short

<img width="493" height="53" alt="image" src="https://github.com/user-attachments/assets/6333f9af-7269-4f8a-b805-23b522506cff" />

----------------- 

Notes:
our git status --short returned no output. That means:
- Your local repository is clean.
- Your application files match the committed GitHub version.
- Git line-ending handling is configured.
- We can safely start adding our DevOps implementation.

----------------------------------------------------------- 
========================================================================================= 

Phase 2 – Terraform project setup 

=======================================================================================

Our next objective is to create the Terraform and Ansible directory structure.


Step 1 – Create project directories
Run:
mkdir -p terraform ansible/playbooks ansible/templates ansible/group_vars docs screenshots

--------------------- 
Notes:

This creates:
Directory                                  	Purpose
terraform/	                                AWS infrastructure definitions
ansible/ playbooks/                         Server configuration and deployment
ansible/templates/	                        Nginx and application configuration templates
ansible/group_vars/	                        Variables for server gro ups
docs/	                                      Architecture and implementation report
screenshots/	                              Assignment evidence 

-------------------------------------------------- 

Step 2 – Verify the structure
Run:
tree -L 2 -d

<img width="736" height="71" alt="image" src="https://github.com/user-attachments/assets/b9e54961-7e2c-4c4f-9a2d-cd88da9869cd" />


notes: as tree is not installed, use:  

Run: 
find . -maxdepth 2 -type d | sort 


<img width="604" height="266" alt="image" src="https://github.com/user-attachments/assets/5bd369de-161b-4cc2-881f-efceb7825c65" />

The directory structure has been created successfully.

---------------------------------------------------- 

. Terraform configuration
--------------------------- 

Step 2 – Create the AWS provider configuration

-------------------------------------------------------

Notes:
Terraform needs an AWS provider to communicate with AWS and create resources such as VPCs, subnets, security groups, and EC2 instances.

We'll use:
- Cloud provider: AWS
- Region: us-east-1
- Provider: HashiCorp AWS
- Credentials: our existing AWS CLI configuration

---------------------------------------------------- 

2.1 Create provider.tf

Run:
cd terraform
nano provider.tf

Paste this configuration:
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}


Save the file:
- Press Ctrl + O
- Press Enter
- Press Ctrl + X

  ------------------------------

  2.2 Create variables.tf
Run:
nano variables.tf

Paste:
variable "aws_region" {
  description = "AWS region for deploying TravelMemory"
  type        = string
  default     = "us-east-1"
}


Save and exit. 

--------------------------------------- 

2.3 Initialize Terraform
Run:
terraform init

<img width="485" height="257" alt="image" src="https://github.com/user-attachments/assets/986fc650-0e4e-405a-a10a-993b3c6c84d0" />


Notes:
This command:
1. Initializes the Terraform working directory.
2. Downloads the AWS provider plugin.
3. Creates the .terraform directory.
4. Creates or updates .terraform.lock.hcl to lock the provider version.
No AWS infrastructure is created by terraform init.

------------------------------------------------- 

2.4 Verify the configuration
After initialization, run:
terraform validate

<img width="549" height="62" alt="image" src="https://github.com/user-attachments/assets/3cb8d91a-1194-4be1-af12-c22e588daccf" />

-------------------------------------------- 

Notes:
output confirms:
- Terraform version is compatible.
- AWS provider hashicorp/aws version 6.73.0 downloaded successfully.
- .terraform.lock.hcl was created.
- terraform validate returned Success! The configuration is valid.
This means Terraform is ready to start defining AWS infrastructure.

------------------------------------------ 
================================================================================================================= 

Phase 3 – Build AWS infrastructure 

=============================================================================================================== 

We'll build the infrastructure in small steps and validate each configuration.

Our planned architecture:

<img width="480" height="183" alt="image" src="https://github.com/user-attachments/assets/ab0cad09-980a-4d9d-949a-8bb109fc4965" />

------------------------------------------------------------ 

Step 1 – Create VPC configuration


-------------------------------------------------- 

What is a VPC?
A Virtual Private Cloud is an isolated network inside AWS where we deploy our EC2 instances and control networking.
All our application servers and database servers will live inside this network.

We will create a VPC with CIDR block 10.0.0.0/16. 

----------------------------------------------------
Our VPC configuration:
Setting                          	Value
VPC name	                      TravelMemory-VPC
AWS region	                    us-east-1
IPv4 CIDR	                      10.0.0.0/16
DNS support                    	Enabled
DNS hostnames	                  Enabled

------------------------------------------- 
  
Step 1.1. Create vpc.tf
You are currently inside the terraform directory.

Run:
notepad vpc.tf

If Windows asks whether to create a new file, click Yes.

-------------------------- 

1.2. Paste this Terraform configuration:
   
resource "aws_vpc" "travelmemory_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_support    = true
  enable_dns_hostnames = true

  tags = {
    Name        = "TravelMemory-VPC"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}

Save the file (Ctrl + S) and close Notepad.

------------------------ 

1.3. Verify the file exists
   
Run in PowerShell:
Get-ChildItem vpc.tf

Then view its content:
Get-Content vpc.tf

<img width="449" height="359" alt="image" src="https://github.com/user-attachments/assets/1d44da8f-e021-4ce3-becb-2d029f403a83" />

----------------------------- 
1.4 — Reinitialize Terraform in Windows
Run: terraform init

<img width="455" height="302" alt="image" src="https://github.com/user-attachments/assets/b59c0689-3726-4de9-8014-abf36d866d35" />

---------------------------------------

1.5. Validate Terraform
Run: terraform validate

<img width="501" height="71" alt="image" src="https://github.com/user-attachments/assets/eee75759-9f73-4a8e-ab44-400cb8fbf284" />



----------------------------------------

Now we'll create our subnet configuration. Our VPC needs two subnets because we want to separate the public-facing application server from our database server.

---------------------------------------- 

Step 2 – Create public and private subnets

---------------------------------------

Notes:
Why do we need two subnets?

<img width="800" height="664" alt="image" src="https://github.com/user-attachments/assets/57863c46-455a-4833-8b98-0240f8a2043a" />



Public subnet
- Web server
- Internet-facing
- Public IP

Private subnet
- MongoDB server
- No public IP
- Restricted access

---------------------------------------------- 

Subnet	    CIDR	        Purpose
Public	    10.0.1.0/24	  React frontend + Node.js backend
Private	    10.0.2.0/24  	MongoDB database

---------------------------------------- 

Both will be inside our VPC 10.0.0.0/16.

----------------------------------------------------- 

2.1 Create subnets.tf

Run: notepad subnets.tf

Paste the following:

# Public Subnet - Web/Application Server
resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.travelmemory_vpc.id
  cidr_block              = "10.0.1.0/24"
  availability_zone        = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name        = "TravelMemory-Public-Subnet"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}

# Private Subnet - Database Server
resource "aws_subnet" "private_subnet" {
  vpc_id                  = aws_vpc.travelmemory_vpc.id
  cidr_block              = "10.0.2.0/24"
  availability_zone        = "us-east-1a"
  map_public_ip_on_launch = false

  tags = {
    Name        = "TravelMemory-Private-Subnet"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}

Save with Ctrl + S and close Notepad.

---------------------------------------- 

2.2 Format and validate
Run:
terraform fmt
terraform validate


<img width="485" height="112" alt="image" src="https://github.com/user-attachments/assets/58b25f4e-48b7-490a-99c3-aac57f6969d5" />

------------------------------------------ 

Notes:

What these settings mean
- vpc_id — associates the subnet with our VPC.
- cidr_block — allocates its IP range.
- availability_zone — places the subnet in a specific AWS availability zone.
- map_public_ip_on_launch = true — automatically assigns public IPs to launched instances in the public subnet.
- map_public_ip_on_launch = false — prevents automatic public IP assignment in the private subnet.
We deliberately use the same availability zone for both subnets to keep this learning deployment simpler

-------------------------------------------- 

Step 3 – Create the Internet Gateway (IGW)

---------------------------- 

Notes:
What is an Internet Gateway?
An Internet Gateway (IGW) is the component that connects our VPC to the internet. But simply attaching an IGW doesn't automatically make a subnet public—later, we'll configure route tables to direct internet traffic through it.



<img width="1774" height="887" alt="image" src="https://github.com/user-attachments/assets/74d13913-89b7-48c7-ab37-02a25a02f74a" />


Our traffic path will eventually be:

Internet ↔ Internet Gateway ↔ Public Subnet ↔ Web EC2 

----------------------------------------------------- 

3.1 Create igw.tf

Run:
notepad igw.tf


Paste:
resource "aws_internet_gateway" "travelmemory_igw" {
  vpc_id = aws_vpc.travelmemory_vpc.id

  tags = {
    Name        = "TravelMemory-IGW"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}

Save (Ctrl + S) and close Notepad.

------------------------------ 

3.2 Format and validate
Run:
terraform fmt
terraform validate


<img width="502" height="91" alt="image" src="https://github.com/user-attachments/assets/96464c2e-deb8-4dce-91d0-544f679592ae" />


--------------------------------- 

Phase 3 – Step 4: Configure Route Tables

-------------------------------------------- 


-------------------------------------------- 

Notes:
What is a route table?
A route table contains rules that determine where network traffic is sent.

For example:
- Traffic destined for our VPC stays within the VPC.
- Traffic destined for the internet (0.0.0.0/0) can be routed through the Internet Gateway for the public subnet.
- Private subnet internet traffic will later go through a NAT Gateway, not directly through the Internet Gateway.


------------------------------------------------------------- 

Our routing design
Subnet	            Destination        	Target
Public	            10.0.0.0/16        	Local VPC
Public            	0.0.0.0/0	          Internet Gateway
Private            	10.0.0.0/16	        Local VPC
Private	            0.0.0.0/0           NAT Gateway (we'll add later)

-------------------------------------------- 

Step 4.1 — Create route-tables.tf

Run: notepad route-tables.tf

Paste the below:
# Public Route Table
resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.travelmemory_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.travelmemory_igw.id
  }

  tags = {
    Name        = "TravelMemory-Public-RT"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}

# Associate Public Route Table with Public Subnet
resource "aws_route_table_association" "public_association" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}

# Private Route Table
resource "aws_route_table" "private_rt" {
  vpc_id = aws_vpc.travelmemory_vpc.id

  tags = {
    Name        = "TravelMemory-Private-RT"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}

# Associate Private Route Table with Private Subnet
resource "aws_route_table_association" "private_association" {
  subnet_id      = aws_subnet.private_subnet.id
  route_table_id = aws_route_table.private_rt.id
} 

}


Save and close Notepad. 


  <img width="529" height="25" alt="image" src="https://github.com/user-attachments/assets/ead3f14b-80da-4637-984d-681611cf53f8" />


================================= 

Step 4.2 — Format and validate
Run:
terraform fmt
terraform validate

<img width="677" height="68" alt="image" src="https://github.com/user-attachments/assets/b2c6f8ea-3bdd-480c-ba85-612fe9d3631a" />

----------------------------- 

Notes:
Why are we not adding the private internet route yet?
The private subnet must not have direct access to the Internet Gateway. Later, we will create a NAT Gateway in the public subnet and add the private route:

Private subnet → NAT Gateway → Internet Gateway → Internet

This allows the private database server to download updates while remaining inaccessible directly from the internet.

----------------------------------------------------------


Phase 3 – Step 5: NAT Gateway

----------------------------------------------------- 

Notes:
Now we need to give our private subnet outbound internet access without exposing it directly to the internet.

Why do we need a NAT Gateway?
Our private database EC2 may need internet access to:
- Download Ubuntu updates.
- Install MongoDB packages.
- Download dependencies during setup.
  
But we don't want the database server to have a public IP or accept direct internet connections.


----------------------------------------------------- 

Our traffic flow:

<img width="560" height="200" alt="image" src="https://github.com/user-attachments/assets/3d4afead-cf97-4a00-b413-2b5ca4ade1f4" />



-------------------- 

Notes:

The NAT Gateway allows outbound connections initiated by the private EC2, but does not allow unsolicited inbound internet connections to it.

Important: NAT Gateway costs
NAT Gateways are not free-tier friendly. They charge hourly, plus data processing and public IPv4-related charges. Even when you are not actively using the application, an existing NAT Gateway can continue accruing charges.

For this assignment, we will create one to satisfy the private-server outbound connectivity requirement, but we must remember to destroy it when finished.


--------------------------------- 

Step 5.1 — Create nat.tf


Open a new file:

Run:notepad nat.tf


Paste:
# Elastic IP for NAT Gateway
resource "aws_eip" "nat_eip" {
  domain = "vpc"

  tags = {
    Name        = "TravelMemory-NAT-EIP"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}

# NAT Gateway in the Public Subnet
resource "aws_nat_gateway" "travelmemory_nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public_subnet.id

  tags = {
    Name        = "TravelMemory-NAT-Gateway"
    Environment = "Dev"
    Project     = "TravelMemory"
  }

  depends_on = [aws_internet_gateway.travelmemory_igw]
}

# Private Subnet Default Route through NAT
resource "aws_route" "private_nat_route" {
  route_table_id         = aws_route_table.private_rt.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.travelmemory_nat.id
}


Save and close Notepad.

---------------------------------- 


Step 5.2 — Format and validate
Run:
terraform fmt
terraform validate 


<img width="511" height="101" alt="image" src="https://github.com/user-attachments/assets/220365c5-cc13-45be-bd4e-785cbe140f12" />


--------------------------------------------------- 

Phase 3 – Step 6: Create Security Groups 

------------------------------------------------- 


6.1 Understand the security design
    We'll create two security groups.



Security Group 1 — Web Server
Public EC2 · React + Node.js + Nginx

Port	          Protocol	      Source	            Purpose
22	            TCP	            Your IP only	      SSH administration
80	            TCP	            0.0.0.0/0	          HTTP
443	            TCP	            0.0.0.0/0	          HTTPS

----------------------------------------------------------------------- 

Security Group 2 — Database Server
Private EC2 · MongoDB

Port	          Protocol	      Source	              Purpose
22            	TCP	            Web SG	              SSH through bastion
27017	          TCP	            Web SG	              MongoDB connections


The database will not have SSH or MongoDB ports open to the public internet.

------------------------------------------------------------------------- 


6.2 Get a public IP address
We need a public IP address so SSH to the web server is restricted to your computer.

Run:
(Invoke-RestMethod -Uri "https://checkip.amazonaws.com").Trim()

<img width="677" height="44" alt="image" src="https://github.com/user-attachments/assets/39c6e7d0-caa4-4115-b27b-f2975c80a960" />


Copy your actual result. We'll use it in Terraform as YOUR_PUBLIC_IP/32. The /32 means only that one IPv4 address is allowed.


--------------------------------------------------------------------------------- 

6.3 Create security-groups.tf
Open:
notepad security-groups.tf 

Paste the following configuration:

# Web Server Security Group
resource "aws_security_group" "web_sg" {
  name        = "TravelMemory-Web-SG"
  description = "Security group for public TravelMemory web server"
  vpc_id     = aws_vpc.travelmemory_vpc.id

  ingress {
    description = "SSH from administrator IP"
    from_port  = 22
    to_port    = 22
    protocol   = "tcp"
    cidr_blocks = ["YOUR_PUBLIC_IP/32"]
  }

  ingress {
    description = "HTTP from internet"
    from_port  = 80
    to_port    = 80
    protocol   = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTPS from internet"
    from_port  = 443
    to_port    = 443
    protocol   = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow outbound traffic"
    from_port  = 0
    to_port    = 0
    protocol   = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "TravelMemory-Web-SG"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
}

# Database Security Group
resource "aws_security_group" "db_sg" {
  name        = "TravelMemory-DB-SG"
  description = "Security group for private MongoDB server"
  vpc_id     = aws_vpc.travelmemory_vpc.id

  ingress {
    description     = "SSH only from web server"
    from_port      = 22
    to_port        = 22
    protocol       = "tcp"
    security_groups = [aws_security_group.web_sg.id]
  }

  ingress {
    description     = "MongoDB only from web server"
    from_port      = 27017
    to_port        = 27017
    protocol       = "tcp"
    security_groups = [aws_security_group.web_sg.id]
  }

  egress {
    description = "Allow outbound traffic"
    from_port  = 0
    to_port    = 0
    protocol   = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "TravelMemory-DB-SG"
    Environment = "Dev"
    Project     = "TravelMemory"
  }
} 

---------------------------- 

6.4 Important edit before validation
In the file, replace:
YOUR_PUBLIC_IP/32 with your actual IP


6.5 Format and validate
After saving, run:
terraform fmt
terraform validate

<img width="518" height="89" alt="image" src="https://github.com/user-attachments/assets/f2a53626-25cc-45dc-aafa-52b295cf29f7" />


----------------------------------------------- 

We have now defined two security groups:

Security Group	              Purpose                    	Access
TravelMemory-Web-SG	          Public web/app server	      SSH from your IP, HTTP (80), HTTPS (443)
TravelMemory-DB-SG	          Private database server	    SSH (22) and MongoDB (27017) only from Web SG

This is an important security design: our MongoDB server will not be directly accessible from the internet.

---------------------------- 

Phase 3 - Step 7 – Prepare the EC2 SSH Key Pair

----------------------------------------- 

The SSH key pair allows us to securely log in to our EC2 instances later. We'll use it for the public Web Server and, through the Web Server, the private Database Server.

Before Terraform creates EC2 instances, we need an SSH key pair. This key will allow you to securely connect to your EC2 servers.


Step 7.1 — Create a dedicated Terraform IAM user


1. Go to IAM → Users
Click Create user.

2. User name
Enter: travelmemory-terraform
Click Next.

3. Set permissions
Select Attach policies directly.

Search for and select: AdministratorAccess
Click Next, review, and Create user.


<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/11295b2c-e1ff-4dd3-bb5c-856553e8d6b1" />


<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/2e8e1f5c-35b3-40d7-9c17-c41efd1c264f" />


4. Create an access key
After the user is created:
1. Open travelmemory-terraform.
2. Go to Security credentials.
3. Scroll to Access keys. 
4. Click Create access key.
5. Select Command Line Interface (CLI).
6. Acknowledge the warning/recommendation.
7. Continue and create the key.
8. Save the access key ID and secret access key securely.


<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/f636e930-90fd-4832-9a0c-89e2275a0989" />

<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/8d0f8eba-de06-4417-986c-e012e40cbd5e" />



<img width="1920" height="1080" alt="image" src="https://github.com/user-attachments/assets/6fd276ed-23cd-4646-aea2-388f59ea887d" />



Step 7.2 — Configure the AWS CLI profile

We are creating a separate AWS CLI profile named travelmemory for this assignment. 

Step 1 — Open PowerShell

Run:
aws configure --profile travelmemory 

Step 2 — Enter the credentials
AWS will prompt you one field at a time:

AWS Access Key ID: Enter the Access Key ID of the new travelmemory- 
terraform IAM user

AWS Secret Access Key: Enter the Secret Access Key corresponding to that access key.

Default region name: us-east-1

Default output format: json



<img width="683" height="129" alt="image" src="https://github.com/user-attachments/assets/f3c7af0d-f4cc-41b1-abd6-87a1b5d06021" />



Step 3 — Verify the new profile
After configuration finishes, run:
aws sts get-caller-identity --profile travelmemory 


Step 4 — Verify the region
Run:
aws configure get region --profile travelmemory


<img width="612" height="138" alt="image" src="https://github.com/user-attachments/assets/55559db7-83dc-41fc-860b-fbeb0f8a5a77" />



Step 5 — Verify permissions to EC2
Run:
aws ec2 describe-key-pairs --region us-east-1 --profile travelmemory --output table



<img width="672" height="232" alt="image" src="https://github.com/user-attachments/assets/8b237118-e6b9-42fd-9e49-06840c95a0e0" />

It returned an empty key-pairs table, which is expected because we haven't created/imported our key pair into this profile yet.



Step 6 - Import your existing SSH key into AWS

We already have the private key saved locally:
C:\Users\sandy\.ssh\travelmemory-key.pem
We'll import the public key corresponding to the downloaded travelmemory-key.pem into AWS rather than generate another key.

------------------------------------------------------- 

Notes:
AWS needs the public key to register an EC2 key pair. We will derive that public key from your private .pem file locally. Your private key stays on your computer.

---------------------------------------------------- 

1. Generate the public key file
In PowerShell, run:
ssh-keygen -y -f "C:\Users\sandy\.ssh\travelmemory-key.pem" > "C:\Users\sandy\.ssh\travelmemory-key.pub"
This extracts the public key from your existing private key.

2. Verify the file exists
Get-Item "C:\Users\sandy\.ssh\travelmemory-key.pub"

<img width="697" height="198" alt="image" src="https://github.com/user-attachments/assets/3b1f0c50-505b-436d-8fc8-4be10bc97e66" />


-------------------------------- 

Notes:

The public key file was successfully generated:

C:\Users\sandy\.ssh\travelmemory-key.pub

This means we have both files now:
File	                                    Purpose
travelmemory-key.pem	                    Private key — used by you to SSH into EC2; never share it
travelmemory-key.pub	                    Public key — safe to register with AWS

The private key stays on your computer. We only import the public key into AWS.

2. Verify the existing key pair
Run :
aws ec2 describe-key-pairs --key-names travelmemory-key --region us-east-1 --profile travelmemory --output table


<img width="675" height="213" alt="image" src="https://github.com/user-attachments/assets/4ffd53fb-5478-4b6a-a55c-f63d44452826" />


------------------------------------------ 

Step 8 — SSH key security verification 

------------------------------------------ 

We will verify 4 things:
1. Private key exists in the correct location.
2. Public key exists.
3. Git is ignoring private key files.
4. Terraform sensitive files are excluded from Git.

-------------------------------------------------------

Step 8.1 — Verify the private key and public key exist
Run this in PowerShell:
Test-Path "C:\Users\sandy\.ssh\travelmemory-key.pem"

Then Run:
Test-Path "C:\Users\sandy\.ssh\travelmemory-key.pub"


<img width="626" height="80" alt="image" src="https://github.com/user-attachments/assets/5e4da27d-97e3-42b2-aee0-79c8c771dd63" />


------------------------------------------------------------------ 


File	                                                      Result
travelmemory-key.pem (private key)	                         Exists
travelmemory-key.pub (public key)	                           Exists

The SSH key files are present in the expected location.


---------------------------------------- 

Step 8.2 — Verify .gitignore protects key files
Now let's verify Git's ignore rules.

Run:
Get-Content .gitignore | Select-String -Pattern "\.pem|\.key|tfstate|tfvars|vault_pass"

This should show the rules that protect SSH keys, Terraform state, variable files, and Ansible secrets.

<img width="670" height="190" alt="image" src="https://github.com/user-attachments/assets/94871db2-ee2f-4363-a48a-96b749fdf4f2" />


------------------------------------ 

our .gitignore contains all the important security exclusion patterns. 

Rule	                            Purpose	                                Result

*.pem                            	Excludes SSH private key files	        True
*.key	                            Excludes key files	                    True
*.tfstate	                        Excludes Terraform state	              True
*.tfstate.*	                      Excludes state-related files	          True
*.tfvars	                        Excludes variable files with values	    True
*.auto.tfvars	                    Excludes auto-loaded variable files	    True
vault_pass.txt	                  Excludes Ansible Vault password file	  True

These rules help prevent sensitive files from accidentally being uploaded to GitHub.

----------------------------------------------------------- 

Step 8.3 — Test the ignore rules themselves
Now let's confirm Git actually recognizes these files as ignored, not just that the rules exist.

Run:
git check-ignore -v test.pem test.key terraform/terraform.tfvars terraform/test.tfstate vault_pass.txt


<img width="675" height="111" alt="image" src="https://github.com/user-attachments/assets/bf0c0c6c-017e-4b5b-ae44-9dc2c21ffb39" />



We are using test filenames only—no real secrets or keys are involved.
Expected: Git should display the matching .gitignore rule for each file.

----------------------------------------------------------------------------------- 

Ignore rules test passed
Test file	                                Matching rule	                            Status
test.pem	                                *.pem	                                    Ignored
test.key	                                *.key	                                    Ignored
terraform/terraform.tfvars	              *.tfvars	                                Ignored
terraform/test.tfstate	                  *.tfstate	                                Ignored
vault_pass.txt	                          vault_pass.txt	                          Ignored 


----------------------------------------------------------- 

Step 8.4 — Final check for accidentally tracked sensitive files
Even when .gitignore is correct, we must check whether any sensitive files were already tracked by Git.

Run these two commands:
git status
git ls-files "*.pem" "*.key" "*.tfstate" "*.tfvars" "vault_pass.txt"


<img width="677" height="225" alt="image" src="https://github.com/user-attachments/assets/20d12bc5-ca17-4b22-9494-13cb1aa3183d" />


Git is not currently tracking any files

---------------------------------------------------------------------------------- 


Step 9 — Configure the Ubuntu AMI lookup

The ami.tf file tells Terraform to find the latest suitable Ubuntu 24.04 server image in AWS. This avoids hardcoding an AMI ID that can change by region.

Now we continue in sequence. Go to the Terraform directory:
cd C:\Users\sandy\TravelMemory-Terraform-Ansible\terraform

9.1 Create ami.tf
You are currently inside the terraform directory, so run:
code ami.tf


A new blank file will open in VS Code. Paste the following code:

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}


 ---------------------------------- 
 
 Save the file using Ctrl + S. 

----------------------------------- 

Notes:
What this configuration does

Configuration	                                              Purpose
aws_ami	                                                  Queries AWS for an AMI
most_recent = true	                                      Selects the newest matching image
owners = ["099720109477"]	                                Restricts results to Canonical (Ubuntu's publisher)
ubuntu-noble-24.04	                                      Ubuntu 24.04 LTS
x86_64	64-bit                                            Intel/AMD architecture
hvm	                                                      Hardware virtual machine virtualization type

--------------------------------

Step 10 — Check our existing Terraform files
let's see what Terraform files we already have, to avoid duplicates.

Run this from your current terraform directory:
Get-ChildItem -Name

<img width="572" height="248" alt="image" src="https://github.com/user-attachments/assets/a8e91d59-b722-4dc8-88d1-3a8024db70ab" />



This is the list all Terraform files currently present.

========================= 


Step 10.1 — Verify your current public IP
Run this in PowerShell:
(Invoke-RestMethod -Uri "https://checkip.amazonaws.com").Trim()

Compare it with the IP currently configured in security-groups.tf: 

If they match → SSH access is configured for your current IP.
If they differ → we'll update the rule before deploying. 


<img width="678" height="43" alt="image" src="https://github.com/user-attachments/assets/6209db64-0842-4619-ba25-95bcaaab839f" />



Output shows that our current public IP has changed, so the existing SSH rule is outdated. We should update it before deploying, otherwise SSH access to the Web EC2 may fail.

Step 10.1.2 — Update the SSH allowed IP
1. Get your current IP 
Run:
(Invoke-RestMethod -Uri "https://checkip.amazonaws.com").Trim()

Copy the IP displayed on your screen.

2. Open security-groups.tf
code security-groups.tf

Find this line inside the Web Server Security Group, under the SSH ingress rule:
cidr_blocks = ["183.83.231.41/32"] 

Replace the old IP with your new IP, keeping /32 at the end. 
Save with Ctrl + S.

3. Verify the change
Run:
Get-Content security-groups.tf

Check that only the Web SG's SSH rule has your new IP, and that the database rules remain unchanged.



Security Groups verification:
run:
Select-String -Path security-groups.tf -Pattern 'SSH from administrator IP' -Context 0,5



Run:
terraform fmt
terraform validate

<img width="684" height="221" alt="image" src="https://github.com/user-attachments/assets/e9993b34-47a1-4065-8c6e-ef17a55d4b23" />


---------------------------- 

Notes:
We have verified all the below:

. SSH restricted to your public IP (/32)
. HTTP and HTTPS accessible publicly
. MongoDB port 27017 restricted to the Web Security Group
. Database SSH restricted to the Web Security Group
. terraform fmt successful
. terraform validate successful

---------------------------------------------------------

Next: Step 10.2 — Create the EC2 configuration
We'll now create ec2.tf for our two instances:
- Web Server EC2: public subnet, public IP, hosts the TravelMemory application.
- Database EC2: private subnet, no public IP, hosts MongoDB.

Step 10.2.1 — Create ec2.tf
In your current PowerShell directory (terraform), 

run:
code ec2.tf

A new blank file will open. Paste the following configuration:

# Public Web Server
resource "aws_instance" "web_server" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type           = "t3.micro"
  subnet_id               = aws_subnet.public_subnet.id
  vpc_security_group_ids  = [aws_security_group.web_sg.id]
  key_name               = "travelmemory-key"
  iam_instance_profile   = aws_iam_instance_profile.ec2_profile.name
  associate_public_ip_address = true

  root_block_device {
    volume_size = 12
    volume_type = "gp3"
  }

  tags = {
    Name        = "TravelMemory-Web-Server"
    Environment = "Dev"
    Project     = "TravelMemory"
    Role        = "Web"
  }
}

# Private Database Server
resource "aws_instance" "db_server" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type           = "t3.micro"
  subnet_id               = aws_subnet.private_subnet.id
  vpc_security_group_ids  = [aws_security_group.db_sg.id]
  key_name               = "travelmemory-key"
  iam_instance_profile   = aws_iam_instance_profile.ec2_profile.name
  associate_public_ip_address = false

  root_block_device {
    volume_size = 12
    volume_type = "gp3"
  }

  tags = {
    Name        = "TravelMemory-DB-Server"
    Environment = "Dev"
    Project     = "TravelMemory"
    Role        = "Database"
  }
} 


Save the file with Ctrl + S. 

----------------------------------- 

Notes:

What this does:
- Creates 2 Ubuntu EC2 instances using the AMI lookup we configured.
- t3.micro keeps compute size small.
- Web server gets a public IP; DB server stays private.
- Both use your SSH key and IAM instance profile.
- 12 GB gp3 root volumes per instance.



EC2 configuration review

Setting	                              Web server	                                Database server
Instance type	                        t3.micro	                                  t3.micro
Subnet	                              Public	                                    Private
Public IP	                            Enabled	                                    Disabled
Security Group	                      Web SG	                                    DB SG
SSH key	                              travelmemory-key	                          travelmemory-key
IAM profile	                          TravelMemory EC2 profile	                  TravelMemory EC2 profile
Root disk	                            12 GB gp3	                                  12 GB gp3



The architecture is correct for our intended design: the application server is internet-facing, while the database server has no public IP.

---------------------------------------------- 

Step 10.2.2 — Format and validate
Run these commands in your Terraform directory:
terraform fmt
terraform validate

<img width="536" height="144" alt="image" src="https://github.com/user-attachments/assets/73eef5e4-bdee-4bfe-ae30-a50b47429a03" />



Step 10.3 — Create outputs.tf
Terraform outputs let us retrieve important information after deployment—especially the public IP of the Web Server and private IP of the Database Server.


10.3.1 Create the file
Run:
code outputs.tf


Paste this configuration:

output "web_server_public_ip" {
  description = "Public IP address of TravelMemory web server"
  value       = aws_instance.web_server.public_ip
}

output "web_server_public_dns" {
  description = "Public DNS of TravelMemory web server"
  value       = aws_instance.web_server.public_dns
}

output "db_server_private_ip" {
  description = "Private IP address of MongoDB server"
  value       = aws_instance.db_server.private_ip
}

output "vpc_id" {
  description = "TravelMemory VPC ID"
  value       = aws_vpc.travelmemory_vpc.id
}



Save using Ctrl + S.

---------------------------- 

Step 10.3.2 — Format and validate outputs

Run these two commands:

terraform fmt
terraform validate


<img width="496" height="80" alt="image" src="https://github.com/user-attachments/assets/a72924d9-e94b-46ac-b8fd-dd282b20da99" />


----------------------- 

Step 10.4 — Run Terraform Plan


Run: 
terraform plan  


<img width="707" height="428" alt="image" src="https://github.com/user-attachments/assets/67671083-b35a-436c-9d4d-af72525edf07" /> 



<img width="691" height="401" alt="image" src="https://github.com/user-attachments/assets/943bbb99-6423-4f19-9deb-310cecba89e7" />



Notes:
This is a preview only. It will not create, modify, or delete AWS resources. It checks what Terraform intends to provision based on your configuration.

We expect approximately 18 resources to be created, including:
- VPC and 2 subnets
- Internet Gateway
- NAT Gateway and Elastic IP
- Route tables and associations
- Security groups
- IAM role and instance profile
- 2 EC2 instances (Web and Database)


------------------------ 



Step 10.5 — Create the AWS infrastructure 

Run:
terraform apply

<img width="621" height="440" alt="image" src="https://github.com/user-attachments/assets/c6c1812e-3392-4a67-980b-3e8ef420a4f5" />


------------------------------ 

Notes:
All 18 resources were created successfully, including both EC2 instances and the NAT Gateway. No errors occurred.

--------------------------- 

Step 1 — Confirm your infrastructure
18 AWS resources provisioned

Web server
- Public IP: 13.220.0.83
- Instance: i-0440166c0a5c35a3a
- Public subnet
  
  Database server
- Private IP: 10.0.2.80
- Instance: i-0f58f163a4431e58f
- Private subnet — no public IP
  
  Networking
- VPC created
- Public and private subnets created
- Internet Gateway created
- NAT Gateway created
- Route tables configured
- Security groups configured
  
  IAM
- EC2 role created
- Instance profile created
- SSM policy attached

- ------------------------ 

Step 1 — Check where your key exists
Run this in PowerShell:
Test-Path "C:\Users\sandy\.ssh\travelmemory-key.pem" 



<img width="721" height="27" alt="image" src="https://github.com/user-attachments/assets/129fa554-648c-42b0-bac2-3df56d34bf0e" />



If it returns True, run:
ssh -i "C:\Users\sandy\.ssh\travelmemory-key.pem" ubuntu@13.220.0.83


<img width="754" height="433" alt="image" src="https://github.com/user-attachments/assets/56c9381d-5394-4da3-b7a0-ee15b1c0919e" />


SSH is successful. You are now connected to your AWS EC2 Web Server (Ubuntu 24.04) in your public subnet.
Our infrastructure is running, so let's move quickly to the Ansible deployment.

=================================================== 

Step 2 — Check your Ansible files
First, exit the EC2 server:
exit


<img width="437" height="65" alt="image" src="https://github.com/user-attachments/assets/148ecdc0-bd9d-490c-b113-6708fbc3d01c" />

Back in PowerShell, run:
cd C:\Users\sandy\TravelMemory-Terraform-Ansible
dir ansible
dir ansible\playbooks

<img width="480" height="233" alt="image" src="https://github.com/user-attachments/assets/dfacc2cf-504b-446e-a713-5ea7e437f549" />

--------------------------------- 

Step 3 — Open Ubuntu (WSL) and check Ansible


From PowerShell, run:
wsl 

Then inside Ubuntu/WSL, run:
cd /mnt/c/Users/sandy/TravelMemory-Terraform-Ansible
ansible --version
find ansible -type f 



<img width="674" height="250" alt="image" src="https://github.com/user-attachments/assets/b8cd53eb-54f7-4eb6-8ffc-d9d05c4d578f" />


----------------- 

Note:
Ansible is installed and working in WSL, and your existing ansible folders are empty. We'll create only the files we need.
Our SSH key is currently on Windows, so first we need to make it accessible securely to Ansible inside WSL.

---------------------------------

Step 4 — Copy your SSH key into WSL
Run this inside Ubuntu/WSL:
mkdir -p ~/.ssh
cp /mnt/c/Users/sandy/.ssh/travelmemory-key.pem ~/.ssh/
chmod 400 ~/.ssh/travelmemory-key.pem
ls -l ~/.ssh/travelmemory-key.pem

<img width="671" height="86" alt="image" src="https://github.com/user-attachments/assets/34ce2321-8a37-4734-a966-71f6303c228a" />



This copies the key into Ubuntu and sets the correct permissions for SSH.
our SSH key is now correctly copied into WSL with secure permissions (400). We can proceed. 


------------------- 

Step 5 — Create the Ansible inventory

From your current WSL terminal,

run:
nano ansible/inventory.ini

Paste this:
[web]
webserver ansible_host=13.220.0.83

[db]
dbserver ansible_host=10.0.2.80

[all:vars]
ansible_user=ubuntu
ansible_ssh_private_key_file=/home/sandhya/.ssh/travelmemory-key.pem

[db:vars]
ansible_ssh_common_args='-o ProxyJump=ubuntu@13.220.0.83 -o StrictHostKeyChecking=no' 



Save in Nano:
1. Ctrl + O → Enter (save)
2. Ctrl + X (exit)


------------------------------- 


Then run:
cat ansible/inventory.ini


<img width="610" height="222" alt="image" src="https://github.com/user-attachments/assets/90364108-01b4-4f02-8092-836a6a7901cd" />


------------------------- 

let's test Ansible connectivity to the public Web EC2 first.


Step 6A — Add the EC2 host key to WSL
Run these inside WSL:
ssh-keyscan -H 13.220.0.83 >> ~/.ssh/known_hosts


Then run:
unset SSH_ASKPASS
ansible web -i ansible/inventory.ini -m ping


<img width="809" height="233" alt="image" src="https://github.com/user-attachments/assets/2f7cb2dd-0d27-4884-9f82-a8c5aed884fa" />



--------------------- 

Next, we'll automate the application deployment.
Step 7 — Check backend and frontend configuration
Run this in WSL from the project root:
ls
ls backend
ls frontend
cat backend/package.json


<img width="706" height="368" alt="image" src="https://github.com/user-attachments/assets/a6ae2021-cf4f-45f4-90d3-1c02c2c7bc87" />

-------------------- 

Notes:

We have confirmed your backend is a Node.js/Express app with a valid npm start script. Now we'll deploy it with Ansible.

We'll first automate MongoDB installation on the private DB server, then deploy backend/frontend on the web server. Since your DB is private, Ansible will reach it through the web server (bastion). 


--------------------------- 


Step 8 — Check the MongoDB and API configuration
Run this single command in WSL:
cat backend/conn.js backend/config.js backend/index.js frontend/package.json


--------------------------- 

Notes:
we have the exact configuration. Your backend uses MONGO_URI, runs on port 3001, and your frontend is React.

We'll configure MongoDB on the private EC2 first. One important note: MongoDB must listen on the private interface and the DB security group must allow port 27017 from the web security group—which we already configured in Terraform.

-----------------------------------------------------


Step 9A — Create SSH configuration

Back in WSL, copy-paste this entire block:


cat > ~/.ssh/config <<'EOF'
Host webserver
    HostName 13.220.0.83
    User ubuntu
    IdentityFile ~/.ssh/travelmemory-key.pem
    IdentitiesOnly yes
    StrictHostKeyChecking no

Host dbserver
    HostName 10.0.2.80
    User ubuntu
    IdentityFile ~/.ssh/travelmemory-key.pem
    IdentitiesOnly yes
    StrictHostKeyChecking no
    ProxyJump webserver
EOF

chmod 600 ~/.ssh/config 

------------------------ 

Then test the private server:
Run: ssh dbserver  

If successful, you'll be inside the private DB EC2. 

Type: exit

Then,

Run:
ansible db -i ansible/inventory.ini -m ping  

if connected, then
Type: exit


<img width="694" height="373" alt="image" src="https://github.com/user-attachments/assets/e33c15c0-6832-485e-981d-e4216b82e264" />


----------------------------------------- 

Notes:
We have successfully connected to the private DB EC2 through the web server using SSH ProxyJump.

Your AWS network design is working exactly as intended:
- Web server: Public subnet, reachable directly via SSH.
- DB server: Private subnet, no public IP.
- SSH ProxyJump: Secure access to DB through the Web server.

----------------------- 

Step 10 — Verify Ansible can reach both servers


Run:
ansible all -i ansible/inventory.ini -m ping 


Expected: both webserver and dbserver return pong.

The direct SSH connection to dbserver worked, so the AWS network path and SSH key are fine. 

----------------------- 



Fix the inventory 
Open it:
nano ansible/inventory.ini

Replace everything with: 

[web]
webserver

[db]
dbserver

[all:vars]
ansible_user=ubuntu
ansible_ssh_private_key_file=/home/sandhya/.ssh/travelmemory-key.pem
ansible_ssh_common_args='-o IdentitiesOnly=yes -o StrictHostKeyChecking=no'



-------------------- 

which already has the ProxyJump configured in ~/.ssh/config.

Save (Ctrl+O, Enter, Ctrl+X), 

then run:
ansible db -i ansible/inventory.ini -m ping -vv


<img width="661" height="244" alt="image" src="https://github.com/user-attachments/assets/9a8ad125-85a8-4389-9dee-a84eae12ac14" />



--------------------------- 

Notes:
Both servers are now reachable by Ansible.

The DB server returned pong, which means your private-server SSH connection through the Web EC2 jump host is working correctly.

We have now verified:
-  Web EC2 — Ansible connection works
- DB EC2 — Ansible connection works through ProxyJump
- Private DB remains inaccessible directly from the internet
- Terraform infrastructure — 18 resources deployed


-------------------- 

Step 11 — Confirm both hosts together
Run:
ansible all -i ansible/inventory.ini -m ping 

You should get SUCCESS and pong for both hosts.


<img width="661" height="211" alt="image" src="https://github.com/user-attachments/assets/a9457def-b58c-400b-a5d2-526f125b619f" />


Step 12 — Check the frontend API files
Run:
cat frontend/src/url.js
cat frontend/src/api.js



Step 13 — Check backend environment template
Run:
cat backend/.env.example 


One quick deployment approach: Ansible installs MongoDB on DB, Node.js and PM2 on Web, then builds React and serves it using Nginx.


Step 14 — Create the production backend environment file
In WSL, run this command to create backend/.env:

cat > backend/.env <<'EOF'
MONGO_URI=mongodb://10.0.2.80:27017/travelmemory
PORT=3001
CORS_ORIGIN=http://13.220.0.83
UPLOAD_DIR=uploads
MAX_UPLOAD_MB=5
TRUST_PROXY=0
EOF 

-------------------------------- 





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










