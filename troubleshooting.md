# VPC and EC2 troubleshooting notes

These are the checks used or documented for the project. They are a troubleshooting guide, not a claim that every failure mode was deliberately induced.

## Website does not open over HTTP

Check in this order:

1. **EC2 state and status checks:** confirm the instance is running and status checks pass.
2. **Public IPv4:** confirm the instance has a public IPv4 address.
3. **Subnet route table:** confirm the public subnet is associated with `Public-RT`.
4. **Default route:** confirm `0.0.0.0/0` targets the attached Internet Gateway.
5. **Internet Gateway:** confirm it is attached to the correct VPC.
6. **Security Group:** confirm inbound TCP/80 is allowed from the intended clients.
7. **Web server:** confirm Apache is installed and running (`sudo systemctl status httpd`).
8. **User Data:** inspect `/var/log/cloud-init-output.log` for bootstrap errors.

## Common symptoms

| Symptom | Checks |
|---|---|
| Connection timed out | Public route, Internet Gateway attachment, public IP, security group, network ACL |
| Connection refused | Apache service status, listener on port 80, host firewall |
| SSH unavailable | Correct key pair, source IP rule, username, instance reachability |
| User Data did not work | Cloud-init output log, package installation, script syntax, outbound access |

## Private subnet checks

- `Private-Subnet` should be associated with `Private-RT`.
- `Private-RT` should retain the VPC local route (`10.0.0.0/16` → local).
- It should not have a direct default route to the Internet Gateway.
- Automatic public IPv4 assignment should be disabled for the private subnet.

A subnet is commonly called public when its associated route table has a route to an Internet Gateway. Disabling automatic public IPv4 assignment alone does not make a subnet private.

## Security reminder

Do not open SSH to the whole internet. Restrict TCP/22 to a trusted IP range or use a managed access method such as AWS Systems Manager where appropriately configured.
