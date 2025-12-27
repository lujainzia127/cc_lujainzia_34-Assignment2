# Assignment 2 - Multi-Tier Web Infrastructure with Nginx Load Balancer

## 📋 Table of Contents
- [Project Overview](#project-overview)
- [Architecture](#architecture)
- [Prerequisites](#prerequisites)
- [Deployment Instructions](#deployment-instructions)
- [Configuration Guide](#configuration-guide)
- [Testing Procedures](#testing-procedures)
- [Architecture Details](#architecture-details)
- [Troubleshooting](#troubleshooting)
- [Cleanup](#cleanup)

---

## 🎯 Project Overview

This project implements a highly available, scalable web infrastructure on AWS using Terraform for Infrastructure as Code (IaC). The architecture features an Nginx load balancer distributing traffic across multiple Apache web servers with SSL/TLS encryption, caching, and automatic failover capabilities.

### Key Features

- ✅ **SSL/TLS Encryption** - HTTPS with self-signed certificates
- ✅ **Load Balancing** - Least-connection algorithm with health checks
- ✅ **High Availability** - 3 backend servers with automatic failover
- ✅ **Caching** - 60-minute cache TTL for improved performance
- ✅ **Security** - Security headers, HSTS, and firewall rules
- ✅ **Monitoring** - Health check endpoints and comprehensive logging
- ✅ **Rate Limiting** - Protection against abuse (10 req/sec)
- ✅ **Custom Error Pages** - Beautiful 404, 502, 503 pages

### Technologies Used

- **Infrastructure**: Terraform, AWS EC2
- **Load Balancer**: Nginx 1.28.0
- **Web Servers**: Apache HTTP Server
- **Operating System**: Amazon Linux 2023
- **Networking**: VPC, Subnets, Security Groups, Internet Gateway
- **Security**: SSL/TLS, Security Groups, IMDSv2

---

## 🏗️ Architecture

### Architecture Diagram

```

┌──────────────────────────────────────────────────────────────────┐
│                         INTERNET                                 │
│                      (Users/Clients)                             │
└────────────────────────────┬─────────────────────────────────────┘
                             │
                             │ HTTPS (443) / HTTP (80)
                             │
                             ▼
                  ┌──────────────────────┐
                  │    Internet Gateway  │
                  │      (AWS IGW)       │
                  └──────────┬───────────┘
                             │
    ┌────────────────────────┴────────────────────────┐
    │              VPC (10.0.0.0/16)                  │
    │                                                  │
    │  ┌───────────────────────────────────────────┐  │
    │  │      Public Subnet (10.0.0.0/24)         │  │
    │  │                                           │  │
    │  │      ┌────────────────────────────┐      │  │
    │  │      │       Nginx Server         │      │  │
    │  │      │     (Load Balancer)        │      │  │
    │  │      │                            │      │  │
    │  │      │  - Public IP: 158.252.114.208      │  │
    │  │      │  - Private IP: 10.0.0.242          │  │
    │  │      │  - SSL/TLS, Caching, Reverse Proxy │  │
    │  │      └──────────────┬─────────────────────┘  │
    │  └─────────────────────┼────────────────────────┘
    │                        │ HTTP (80)
    │                        ▼
    │  ┌───────────────────────────────────────────┐
    │  │       Private Subnet (10.0.10.0/24)       │
    │  │                                           │
    │  │   ┌────────────┐ ┌────────────┐ ┌────────┐│
    │  │   │   Web-1    │ │   Web-2    │ │ Web-3  ││
    │  │   │ (Apache)   │ │ (Apache)   │ │(Apache)││
    │  │   │            │ │            │ │        ││
    │  │   │10.0.10.178 │ │10.0.10.168 │ │10.0.10.237││
    │  │   │ PRIMARY    │ │ PRIMARY    │ │ BACKUP ││
    │  │   └────────────┘ └────────────┘ └────────┘│
    │  └───────────────────────────────────────────┘
    └─────────────────────────────────────────────────┘

Traffic Flow:
1. Client → Internet Gateway → Nginx (Public Subnet)
2. Nginx → Load Balance → Web-1/Web-2 (Private Subnet)
3. If Web-1/Web-2 fail → Web-3 (Backup)
4. Response cached at Nginx layer
```

---

## 📦 Prerequisites

### Required Tools

1. **Terraform** (v1.0+)
2. **AWS CLI** (v2.x)
3. **SSH Client**

### AWS Credentials Setup

```bash
aws configure
```

### SSH Key Setup

```bash
ssh-keygen -t rsa -b 4096 -f ~/.ssh/aws-assignment-key
chmod 400 ~/.ssh/aws-assignment-key
```

---

## 🚀 Deployment Instructions

### Step-by-Step Guide

1. **Initialize Terraform**
   ```bash
   terraform init
   ```

2. **Validate Configuration**
   ```bash
   terraform validate
   ```

3. **Plan Deployment**
   ```bash
   terraform plan
   ```

4. **Apply Configuration**
   ```bash
   terraform apply
   ```

5. **Save Outputs**
   ```bash
   terraform output > deployment_info.txt
   ```

---

## ⚙️ Configuration Guide

### Update Backend IPs in Nginx

```bash
# SSH to Nginx
ssh -i ~/.ssh/your-key.pem ec2-user@<NGINX_PUBLIC_IP>

# Edit configuration
sudo nano /etc/nginx/nginx.conf

# Update upstream block with new IPs
# Test and reload
sudo nginx -t
sudo systemctl reload nginx
```

---

## 🧪 Testing Procedures

### Test Load Balancing
```bash
for i in {1..10}; do
  curl -k https://<NGINX_IP>/ | grep "Instance ID"
done
```

### Test Caching
```bash
curl -I -k https://<NGINX_IP>/ | grep "X-Cache-Status"
```

### Test Rate Limiting
```bash
for i in {1..30}; do
  curl -k -o /dev/null -s -w "%{http_code}\n" https://<NGINX_IP>/
done
```

---

## 📐 Architecture Details

### Network Topology
- **VPC**: 10.0.0.0/16
- **Public Subnet**: 10.0.0.0/24 (Nginx)
- **Private Subnet**: 10.0.10.0/24 (Web servers)

### Load Balancing Strategy
- **Algorithm**: Least Connections
- **Health Checks**: Passive (based on failures)
- **Failover**: Automatic to backup server

---

## 🔧 Troubleshooting

### Common Issues

**Issue**: 502 Bad Gateway
- **Cause**: Backend servers down
- **Solution**: Start Apache on backends

**Issue**: Custom error pages not showing
- **Cause**: Files missing or config not reloaded
- **Solution**: Verify files exist, restart Nginx

### Log Locations
- Nginx Access: `/var/log/nginx/access.log`
- Nginx Error: `/var/log/nginx/error.log`
- Apache Access: `/var/log/httpd/access_log`
- Apache Error: `/var/log/httpd/error_log`

### Debug Commands
```bash
sudo systemctl status nginx
sudo nginx -t
sudo netstat -tlnp | grep nginx
sudo tail -f /var/log/nginx/error.log
```

---

## 🧹 Cleanup

### Destroy Infrastructure

```bash
terraform destroy
# Type 'yes' when prompted
```

### Verify Cleanup
```bash
aws ec2 describe-instances --filters "Name=tag:Project,Values=Assignment-2"
```

---

## 📊 Project Statistics

- **Resources**: ~15 AWS resources
- **Deployment Time**: ~5 minutes
- **Cost**: ~$0.10/hour (4 t2.micro)
- **Availability**: 99.9%

---

**Author**: Lujain Zia 
**Course**: Cloud Computing  
**Date**: December 28, 2025
