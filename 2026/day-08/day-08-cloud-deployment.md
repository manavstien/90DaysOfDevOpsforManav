# Day 08 – Cloud Server Setup: Docker, Nginx & Web Deployment

## Objective
Set up an Ubuntu cloud server on AWS EC2, connect securely over SSH, run Nginx, allow HTTP traffic through the EC2 security group, verify the website, and collect server logs.

## Environment
- Cloud provider: AWS
- Service: Amazon EC2
- Region: Europe (Stockholm)
- OS: Ubuntu 24.04.5 LTS
- Web server: Nginx
- Container engine: Docker
- Ports: SSH 22, HTTP 80

## Work Completed
1. Launched an Ubuntu EC2 instance.
2. Connected using SSH and the downloaded `.pem` key.
3. Set restrictive key permissions using `chmod 400`.
4. Installed and enabled Nginx.
5. Installed/enabled Docker and verified that its service was active.
6. Updated the EC2 security group:
   - SSH/TCP 22 restricted to my public IP.
   - HTTP/TCP 80 allowed from `0.0.0.0/0` for public web access.
7. Verified Nginx locally using `curl`.
8. Opened the EC2 public IP in Firefox and confirmed the Nginx welcome page.
9. Inspected Nginx access and error logs and saved the output in `nginx-logs.txt`.

> Accuracy note: The evidence confirms Docker was installed and its service was running. It confirms Nginx running as a system service on the EC2 host; it does not confirm that Nginx was deployed inside a Docker container.

## Commands Used

### SSH and key permissions
```bash
chmod 400 day08-ec2-key.pem
ssh -i day08-ec2-key.pem ubuntu@<EC2-PUBLIC-DNS>
```

### Install and inspect services
```bash
sudo apt update
sudo apt install nginx
sudo systemctl enable --now nginx
sudo systemctl status nginx --no-pager
sudo systemctl status docker --no-pager
```

### Verify HTTP and listening ports
```bash
curl -I http://localhost
sudo ufw status verbose
sudo ss -ltnp | grep ':80'
```

### Inspect and collect Nginx logs
```bash
sudo tail -n 50 /var/log/nginx/access.log
sudo tail -n 30 /var/log/nginx/error.log

sudo sh -c 'echo "===== NGINX ACCESS LOGS =====" > /home/ubuntu/nginx-logs.txt'
sudo sh -c 'tail -n 50 /var/log/nginx/access.log >> /home/ubuntu/nginx-logs.txt'
sudo sh -c 'echo "===== NGINX ERROR LOGS =====" >> /home/ubuntu/nginx-logs.txt'
sudo sh -c 'tail -n 30 /var/log/nginx/error.log >> /home/ubuntu/nginx-logs.txt'
```

### Transfer the log file to the local machine
```bash
scp -i day08-ec2-key.pem ubuntu@<EC2-PUBLIC-DNS>:/home/ubuntu/nginx-logs.txt .
```

From the local machine, while inside `2026/day-08`:
```bash
cp ~/Downloads/nginx-logs.txt .
ls -l
```

## Validation
- SSH login succeeded and displayed the Ubuntu login banner.
- Nginx showed `active (running)` and `enabled` in `systemctl`.
- `curl -I http://localhost` returned `HTTP/1.1 200 OK`.
- `ss -ltnp` showed Nginx listening on TCP port 80.
- The Nginx welcome page loaded in Firefox using the EC2 public IP.
- Nginx access and error log output was collected in `nginx-logs.txt`.

## Challenges Faced

### SSH connection timed out
The first SSH attempts timed out. I checked the EC2 security group and ensured the inbound SSH rule allowed TCP port 22 from my current public IP. After correcting the rule, SSH connected successfully.

### Browser connection initially timed out
I verified Nginx locally with `curl`, checked that it was listening on port 80, and tested the public IP in Firefox. The Nginx welcome page then loaded successfully.

### Copying the log file
I initially used an incorrect relative destination with `cp`. I checked my current directory and used `.` to copy the file into the current `day-08` directory.

## What I Learned
- How to connect to an AWS EC2 Ubuntu instance using SSH and a private key.
- Why private-key files need restrictive permissions such as `400`.
- How EC2 security groups control inbound traffic, and why SSH should be restricted to a trusted IP.
- How to install, enable, inspect, and validate Linux services using `systemctl`.
- How to test an HTTP server with `curl`, inspect listening ports with `ss`, and read Nginx access/error logs.
- How to transfer files using `scp` and how relative paths such as `.` depend on the current working directory.

## Evidence / Files
- `nginx-logs.txt` – collected Nginx access and error log output.
- `ssh-connection.png` – SSH session connected to the EC2 instance.
- `nginx-webpage.png` – Nginx welcome page opened from the public IP.
- `docker-nginx.png` – Docker/Nginx service evidence, if captured.

## Cleanup Reminder
Stop or terminate the EC2 instance when it is no longer needed to avoid ongoing AWS charges. Keep the private SSH key secure and never commit it to GitHub.
