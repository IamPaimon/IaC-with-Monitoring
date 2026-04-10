# 🚀 Terraform AWS EC2 Infrastructure with CloudWatch Monitoring

## 📌 Project Overview

This project demonstrates how to provision cloud infrastructure on Amazon Web Services (AWS) using Infrastructure as Code (IaC) with Terraform. It deploys an Ubuntu-based EC2 instance and integrates monitoring using CloudWatch.

The goal of this project is to showcase practical DevOps skills including infrastructure automation, modular Terraform design, and basic monitoring setup.

---

## 🛠️ Tech Stack

* **Terraform** – Infrastructure provisioning
* **Amazon EC2** – Compute service
* **Amazon CloudWatch** – Monitoring and alerting
* **Ubuntu (22.04 LTS)** – Operating system

---

## ⚙️ Key Features

* ✅ Provision EC2 instance using Terraform
* ✅ Dynamic Ubuntu AMI (no hardcoding, avoids errors)
* ✅ Modular Terraform structure (reusable code)
* ✅ Apache web server auto-installed using user data
* ✅ CloudWatch CPU utilization alarm
* ✅ Clean and scalable project structure

---

## 🏗️ Architecture Overview

User → Terraform → AWS Infrastructure
↳ EC2 Instance (Ubuntu + Apache)
↳ Security Group (Ports 22, 80)
↳ CloudWatch Alarm (CPU Monitoring)

---

## 📂 Project Structure

```
terraform-aws-ec2-cloudwatch/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── versions.tf
│
├── modules/
│   └── ec2/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
│
├── scripts/
│   └── user_data.sh
│
└── README.md
```

---

## ▶️ Getting Started

### 1️⃣ Prerequisites

Make sure you have installed:

* Terraform
* AWS CLI
* AWS Account with configured credentials

---

### 2️⃣ Configure AWS Credentials

```bash
aws configure
```

Enter your:

* Access Key
* Secret Key
* Region (e.g., ap-south-1)

---

### 3️⃣ Initialize Terraform

```bash
terraform init
```

---

### 4️⃣ Preview Infrastructure

```bash
terraform plan
```

---

### 5️⃣ Deploy Infrastructure

```bash
terraform apply
```

Type `yes` when prompted.

---

## 🌐 Access the Application

After deployment, Terraform will output a public IP:

```
http://<public-ip>
```

You should see:

**Terraform Module Project**

---

## 📊 Monitoring

* CloudWatch alarm is configured to monitor EC2 CPU usage
* Triggers when CPU utilization exceeds 70%
* Helps in proactive infrastructure monitoring

---

## 🧹 Cleanup Resources

To avoid AWS charges:

```bash
terraform destroy
```

---

## 🚀 Future Enhancements

* Add IAM Roles for secure access
* Implement S3 backend with DynamoDB locking
* Add CloudWatch Agent for memory & disk metrics
* Setup CI/CD pipeline (GitHub Actions / Jenkins)
* Introduce Auto Scaling & Load Balancer

---

## 🎯 Learning Outcomes

* Hands-on experience with Terraform
* Understanding of Infrastructure as Code principles
* AWS EC2 provisioning and configuration
* Cloud monitoring with CloudWatch
* Writing modular and reusable infrastructure code

---

## 👨‍💻 Author

**Ritesh Bhosle**

---

## ⭐ If you found this useful

Give this repo a star and feel free to fork it!
