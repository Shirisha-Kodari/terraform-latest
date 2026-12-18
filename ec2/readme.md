# aws resource 
aws_instance  -->type of resource on aws 

instance _type -->define cpu and memory to ec2 instance 

vpc_security_group_ids = [ aws_security_group.allow_all.id ] -->sg group id attched to ec2 instance 

protocol         = "-1" -->this allow us to allowing all traffic from internet and ALL protocols.
-1 -->all protocals 
"-1 means all protocols.
So this rule allows all types of IP traffic.
0.0.0.0/0-->So this rule allows traffic from anywhere on the internet

# tags:
* tags: tags are used for identitfy the resources and filter the resoures 
Name = "HelloWorld"

Name is a key and vaule is helloworld 

# life cycle :

create_before_destroy = true tells Terraform to create the new resource first and destroy the old resource afterward when a replacement is required.

This can help reduce downtime in situations where Terraform needs to replace the resource."


# troubleshhoting:

if ec2 instance running but we are not able to connect server what is the issue?

first we check the instance running or not successfully through status 3/3 

then we check security groups the ssh port 22 allowed or not 

after that where your instce created vpc or not that vpc attach to igw 
we check vpc attched to igw and also check route 

route attched to internete to our subnet from igw 


## EC2 Troubleshooting – Instance Running but Unable to Connect

"If my EC2 instance is running, but I am not able to connect to the server, I will troubleshoot it step by step.

### Step 1: Check Instance Status

First, I check whether the EC2 instance is actually running.

I check the **Instance State** and **Status Checks** in the AWS console.

If the status checks are healthy, the instance should show **2/2 checks passed**.

These checks verify the instance and underlying AWS system health.

### Step 2: Check Security Group

Next, I check the Security Group attached to the EC2 instance.

For SSH access, port **22** should be allowed.

For example:

```text
Protocol: TCP
Port: 22
Source: My IP
```

I also check the outbound rules.

### Step 3: Check VPC and Subnet

Next, I check which **VPC and subnet** the EC2 instance is using.

I verify that the subnet is configured correctly.

### Step 4: Check Internet Gateway

If the instance is in a public subnet and I want to connect directly from the internet, I check whether the VPC has an **Internet Gateway** attached.

The flow should be:

```text
Internet
   ↓
Internet Gateway
   ↓
VPC
   ↓
Public Subnet
   ↓
EC2 Instance
```

### Step 5: Check Route Table

Then I check the Route Table associated with the subnet.

For a public subnet, there should be a default route:

```text
0.0.0.0/0 → Internet Gateway
```

This allows traffic from the subnet to reach the internet through the Internet Gateway.

### Step 6: Check Public IP

I also check whether the EC2 instance has a **Public IPv4 address or Elastic IP**.

If there is no public IP, I cannot directly SSH to the instance from the public internet.

### Step 7: Check Network ACL

If everything looks correct, I check the **Network ACL** associated with the subnet.

I verify that inbound and outbound traffic for SSH is not being blocked.

### Step 8: Check SSH Command and Key

Finally, I verify that I am using the correct:

* Public IP address
* Username
* `.pem` key
* SSH command

For example:

```bash
ssh -i my-key.pem ec2-user@<PUBLIC-IP>
```

For Ubuntu:

```bash
ssh -i my-key.pem ubuntu@<PUBLIC-IP>
```

## Short Interview Answer

"If my EC2 instance is running but I cannot connect, I troubleshoot it layer by layer.

First, I check the instance state and status checks. Then I check the Security Group and make sure SSH port 22 is allowed.

Next, I verify the VPC and subnet configuration. If it is a public instance, I check that the VPC has an Internet Gateway and that the subnet route table has `0.0.0.0/0` pointing to the Internet Gateway.

Then I check whether the instance has a public IP, verify the Network ACL, and finally check the SSH username, key, and connection command.

This helps me identify whether the issue is with the instance, security group, networking, or SSH configuration."
