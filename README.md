# AWS VPC Network Design and Deployment

## Project Overview
Designed and deployed a custom Amazon Virtual Private Cloud (VPC) with public and private subnets, Internet Gateway, route tables, security groups and an EC2-hosted web server.

**Cloud Provider:** Amazon Web Services (AWS)  
**Region:** Asia Pacific (Mumbai) – ap-south-1  
**Project Level:** Beginner / Hands-on

## Architecture

```text
                  Internet
                     |
              Internet Gateway
                     |
                  my-vpc
                10.0.0.0/16
                     |
          -----------------------
          |                     |
     Public Subnet        Private Subnet
     10.0.1.0/24          10.0.2.0/24
          |                     |
      Public-RT              Private-RT
          |                     |
       EC2 Web              Internal use
       Server               (No direct IGW route)
          |
     Security Group
       HTTP: 80
       SSH: 22
          |
       Apache
       Web Server
```

## AWS Services Used

- Amazon VPC
- Public and Private Subnets
- Internet Gateway
- Route Tables
- Amazon EC2
- Security Groups
- Amazon Linux 2023
- Apache HTTP Server

## Implementation Steps

1. Created a custom VPC with CIDR `10.0.0.0/16`.
2. Created a public subnet with CIDR `10.0.1.0/24`.
3. Created a private subnet with CIDR `10.0.2.0/24`.
4. Created and attached an Internet Gateway.
5. Configured the public route table for internet access.
6. Configured a private route table without a direct Internet Gateway route.
7. Configured automatic public IPv4 assignment for the public subnet.
8. Disabled automatic public IPv4 assignment for the private subnet.
9. Created a Security Group with HTTP and restricted SSH access.
10. Launched an Amazon Linux 2023 EC2 instance in the public subnet.
11. Installed and configured Apache using EC2 User Data.
12. Tested website accessibility through the EC2 public IPv4 address.

## Security Configuration

- Restricted SSH access to the administrator's IP address.
- Allowed HTTP traffic on port 80.
- Kept the private subnet without a direct Internet Gateway route.
- Used separate route tables for public and private subnets.

## Project Outcome

Successfully deployed and accessed a web server hosted on an EC2 instance inside a custom AWS VPC.

Developed practical knowledge of AWS networking, subnet configuration, routing, security groups and basic connectivity troubleshooting.

## Skills Demonstrated

AWS Networking | VPC | EC2 | Subnetting | CIDR | Internet Gateway | Route Tables | Security Groups | Linux | Apache | Cloud Infrastructure

## Future Improvements

- Deploy an EC2 instance in the private subnet.
- Configure NAT Gateway when outbound private-subnet internet access is required.
- Implement VPC Flow Logs.
- Configure monitoring using Amazon CloudWatch.
- Explore Infrastructure as Code using Terraform.

## Author
Himanshu Soni

GitHub: https://github.com/himanshusoni12
