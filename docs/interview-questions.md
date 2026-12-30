# AWS VPC interview questions and answers

## 1. What is an Amazon VPC?
A logically isolated virtual network in AWS where you define IP ranges, subnets, route tables, and network connectivity.

## 2. What is the difference between a public and private subnet?
A public subnet's associated route table has a route to an Internet Gateway. A private subnet does not have a direct route to an Internet Gateway.

## 3. What does an Internet Gateway do?
It enables communication between a VPC and the internet for resources that also have suitable addressing and routing, and whose security controls permit the traffic.

## 4. What is a route table?
A set of routing rules that determines where network traffic from a subnet is directed.

## 5. What does `0.0.0.0/0` mean?
It represents all IPv4 destinations and is commonly used as a default route.

## 6. What is a Security Group?
A stateful virtual firewall associated with network interfaces/instances that controls inbound and outbound traffic.

## 7. How is a Network ACL different from a Security Group?
A Network ACL is stateless and applies at the subnet boundary; a Security Group is stateful and applies to network interfaces.

## 8. Why restrict SSH to My IP?
It reduces exposure by allowing administrative access only from a trusted source address instead of the entire internet.

## 9. Why place databases in private subnets?
To avoid direct public internet exposure and limit access to approved application or administrative paths.

## 10. What would you check if an EC2 website is unreachable?
Check instance status, public IPv4, subnet association, route to the Internet Gateway, Internet Gateway attachment, Security Group and Network ACL rules, and whether the web server is running.
