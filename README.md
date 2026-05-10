#  Resume Portal — Production AWS Infrastructure

A fully production-grade Resume Submission Portal built on AWS using Terraform.
Applicants submit their resume through a secure HTTPS frontend, which uploads
to S3, saves to RDS PostgreSQL, and sends a confirmation email via SES.

---

##  Architecture Overview
User Browser
↓
CloudFront (CDN + HTTPS)
↓
S3 (Static Frontend)
API Calls:
↓
Route53 (api.yourdomain.com)
↓
ALB (HTTP → HTTPS redirect)
↓
Auto Scaling Group
↓
EC2 (Nginx + Flask)
↓
RDS PostgreSQL + S3 (resumes) + SES (email)

---

## ☁️ AWS Services Used

| Service | Purpose |
|---------|---------|
| VPC | Isolated network (public + private subnets) |
| ALB | Load balancer with HTTPS termination |
| EC2 + ASG | Auto-scaling Flask app backend |
| RDS PostgreSQL | Application database |
| S3 | Frontend hosting + resume storage |
| CloudFront | CDN for frontend |
| Route53 | DNS management |
| ACM | SSL/TLS certificates |
| Secrets Manager | Secure DB credentials |
| SES | Confirmation emails |
| KMS | Encryption for S3 + RDS |
| WAF | Web Application Firewall |
| SSM | Secure instance access (no SSH) |
| CloudWatch | Logs + VPC Flow Logs |
| IAM | Least-privilege EC2 role |

---

## 🌐 Networking

- VPC `10.0.0.0/16`
- 2 Public Subnets → ALB
- 2 Private Subnets → EC2 + RDS
- Internet Gateway → public internet access
- NAT Gateway → private subnet outbound access
- VPC Flow Logs → CloudWatch

---

## 🔐 Security

- **Security Groups**: ALB (80/443), EC2 (80 from ALB only), RDS (5432 from EC2 only)
- **IAM Role**: SSM, S3, Secrets Manager, SES, KMS, CloudWatch
- **KMS Encryption**: S3 bucket + RDS database
- **WAF**: AWS Managed Rules
- **No SSH**: SSM Session Manager only
- **No public RDS**: private subnet only

---

## 📁 Project Structure
.
├── versions.tf
├── variables.tf
├── terraform.tfvars.example    ← copy to terraform.tfvars
├── vpc.tf
├── security-groups.tf
├── iam.tf
├── kms.tf
├── s3.tf
├── alb-asg.tf
├── rds-secrets.tf
├── route53-acm.tf
├── waf-ses.tf
├── vpc-flow-logs.tf
├── cloudfront.tf
├── outputs.tf
├── user_data.sh
└── frontend/
└── index.html

---

## ⚙️ Prerequisites

- AWS account with appropriate permissions
- Terraform >= 1.0
- A domain name with a Route53 hosted zone
- AWS CLI configured (`aws configure`)

---

## 🚀 Deployment

### 1. Clone the repo

```bash
git clone https://github.com/YOUR-USERNAME/YOUR-REPO.git
cd YOUR-REPO
```

### 2. Configure variables

```bash
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars`:

```hcl
aws_region       = "us-east-1"
project_name     = "rp"
domain_name      = "yourdomain.com"
frontend_domain  = "resume.yourdomain.com"
api_domain       = "api.yourdomain.com"
sender_email     = "your@email.com"
db_username      = "portaladmin"
db_password      = "YourStrongPassword123!"
desired_capacity = 1
min_size         = 1
max_size         = 3
```

### 3. Update frontend API URL

In `frontend/index.html` find and update:

```javascript
const API_URL = 'https://api.yourdomain.com/submit';
```

### 4. Verify sender email in SES

```bash
aws ses verify-email-identity \
  --email-address your@email.com \
  --region us-east-1
```

Check your inbox and click the verification link.

### 5. Deploy

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

### ⏳ Deployment Time

| Resource | Time |
|----------|------|
| ACM Certificate validation | ~1–5 min |
| RDS creation | ~5–10 min |
| CloudFront propagation | ~10–15 min |
| **Total** | **~15–25 min** |

---

## 🧪 Testing

```bash
# Health check
curl https://api.yourdomain.com/health

# Test submission
curl -X POST https://api.yourdomain.com/submit \
  -H "Content-Type: application/json" \
  -d '{
    "fullName": "Test User",
    "email": "your@email.com",
    "phone": "1234567890",
    "position": "Engineer",
    "skills": "Python, AWS, Terraform",
    "fileName": "test.pdf",
    "resume": "JVBERi0xLjQKJeLjz9MKCg=="
  }'
```

Frontend: `https://resume.yourdomain.com`

---

## ⚠️ Important Notes

### SES Sandbox
By default AWS SES is in sandbox mode:
- Sender email must be verified
- Recipient emails must also be verified
- Request production access to send to anyone

### Route53
- Hosted zone must exist before deploying
- Domain must be in the same AWS account

### SSM Access (no SSH needed)
```bash
aws ssm start-session \
  --target INSTANCE-ID \
  --region us-east-1
```

---

## 💸 Cost Warning

This project creates **billable AWS resources**:

| Resource | Estimated Cost |
|----------|---------------|
| NAT Gateway | ~$32/month |
| ALB | ~$16/month |
| EC2 (t3.micro) | ~$8/month |
| RDS (db.t3.micro) | ~$15/month |
| CloudFront | Pay per use |
| WAF | ~$5/month |
| KMS | ~$1/month |

> 💡 **Destroy when not in use:**
> ```bash
> terraform destroy
> ```

---

## 🔍 Troubleshooting

| Problem | Solution |
|---------|----------|
| SSM offline | Check IAM role has `AmazonSSMManagedInstanceCore` |
| 502 Bad Gateway | Flask app crashed — check `journalctl -u rp-app` |
| Failed to fetch | Check ALB `idle_timeout = 120` |
| SES error | Verify sender email in SES console |
| Certificate pending | Wait for DNS propagation (~5 min) |

---

## 🧠 Key Concepts

- **Launch Template** → EC2 instance blueprint
- **Auto Scaling Group** → manages EC2 instances
- **ALB** → traffic entry point with health checks
- **CloudFront** → CDN for fast global frontend delivery
- **Secrets Manager** → secure DB credentials (no hardcoding)
- **SSM** → secure shell access without opening port 22

---

## ✅ What You Get

- ✅ Fully working HTTPS web application
- ✅ Auto-scaling backend
- ✅ Resume uploads to encrypted S3
- ✅ Applications saved to PostgreSQL
- ✅ Email confirmation via SES
- ✅ No SSH keys needed
- ✅ Production-grade security
- ✅ Infrastructure as Code (100% Terraform)

---

## 👨‍💻 Author

Built with strengh 💪 and a lot of debugging.
