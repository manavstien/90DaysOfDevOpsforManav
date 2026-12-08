# Day 15 – Networking Concepts: DNS, IP, Subnets & Ports

## 1. DNS (Domain Name System)

DNS translates human-readable domain names into IP addresses that computers use to communicate.

### How DNS resolution works

1. A user enters a domain name, such as `google.com`, in the browser.
2. The browser checks its DNS cache.
3. If the address is not cached, the request goes to a DNS resolver.
4. The resolver finds the corresponding IP address and returns it.
5. The browser uses that IP address to establish a connection with the destination server.

### Common DNS record types

| Record | Purpose |
|---|---|
| A | Maps a domain to an IPv4 address |
| AAAA | Maps a domain to an IPv6 address |
| CNAME | Creates an alias for another domain name |
| MX | Specifies mail servers for a domain |
| NS | Identifies authoritative DNS name servers |

### Practical: DNS lookup

Command:

```bash
dig google.com
```

Important output:

```text
status: NOERROR

QUESTION SECTION:
google.com.    IN    A

ANSWER SECTION:
google.com.    40    IN    A    74.125.131.139
google.com.    40    IN    A    74.125.131.113
google.com.    40    IN    A    74.125.131.101
google.com.    40    IN    A    74.125.131.102
google.com.    40    IN    A    74.125.131.138
google.com.    40    IN    A    74.125.131.100
```

Observations:

- DNS lookup was successful (`NOERROR`).
- The requested record type was A (IPv4).
- DNS returned six IPv4 addresses.
- TTL observed: 40 seconds.
- Query time: 2 milliseconds.
- DNS resolver: `127.0.0.53`, the local systemd-resolved stub resolver.

**TTL (Time To Live):** Specifies how long a DNS response can remain cached before it needs refreshing.

---

## 2. IP Addressing

An IPv4 address is a 32-bit address represented using four decimal octets separated by dots.

Example:

```text
192.168.1.10
```

Each octet contains 8 bits and can represent values from 0 to 255.

### Public vs Private IP addresses

- Public IP: Used for communication over the public internet.
- Private IP: Used within private networks and is not directly routable over the public internet.

### Private IPv4 address ranges

| Private IP range | CIDR |
|---|---|
| 10.0.0.0 – 10.255.255.255 | 10.0.0.0/8 |
| 172.16.0.0 – 172.31.255.255 | 172.16.0.0/12 |
| 192.168.0.0 – 192.168.255.255 | 192.168.0.0/16 |

### Practical: Inspect network interfaces

Command:

```bash
ip addr show
```

My EC2 instance returned the following relevant output:

```text
2: ens5: <BROADCAST,MULTICAST,UP,LOWER_UP>
    mtu 9001
    link/ether 0a:ff:da:68:4c:dd
    inet 172.31.32.229/20
    brd 172.31.47.255
    scope global dynamic ens5
    inet6 fe80::8ff:daff:fe68:4cdd/64
    scope link
```

Observations:

- `ens5` is the active network interface.
- `172.31.32.229` is the EC2 instance's private IPv4 address.
- `/20` is its CIDR prefix.
- `172.31.47.255` is the subnet broadcast address.
- `dynamic` indicates that the address was dynamically assigned.
- `fe80::...` is a link-local IPv6 address.

The IPv4 address belongs to the private range `172.16.0.0/12`.

---

## 3. CIDR and Subnetting

CIDR stands for Classless Inter-Domain Routing.

It represents how many bits of an IP address are used for the network portion.

Example:

```text
192.168.1.10/24
```

- IPv4 address length: 32 bits.
- Network bits: 24.
- Host bits: 8.
- Total addresses: 2^8 = 256.
- Conventionally usable host addresses: 256 - 2 = 254.

### CIDR reference table

| CIDR | Subnet mask | Total addresses | Usable hosts |
|---|---|---:|---:|
| /24 | 255.255.255.0 | 256 | 254 |
| /16 | 255.255.0.0 | 65,536 | 65,534 |
| /28 | 255.255.255.240 | 16 | 14 |

Formula:

```text
Host bits = 32 - CIDR prefix
Total addresses = 2^(Host bits)
Usable hosts = Total addresses - 2
```

The conventional usable-host calculation excludes the network and broadcast addresses.

### Why do we create subnets?

1. Divide large networks into smaller networks.
2. Organise application, database and other resources.
3. Improve network isolation and security.
4. Manage IP address allocation efficiently.

---

## 4. Ports and Services

A port identifies a particular service or application endpoint on a machine.

An IP address identifies the machine, while the port helps identify the service to which traffic should be delivered.

### Common ports

| Port | Service | Purpose |
|---:|---|---|
| 22 | SSH | Remote server access |
| 53 | DNS | Domain name resolution |
| 80 | HTTP | Web traffic |
| 443 | HTTPS | Secure web traffic |
| 3306 | MySQL | Database connections |
| 6379 | Redis | In-memory data store |
| 27017 | MongoDB | NoSQL database |

### Practical: Inspect listening ports

Command:

```bash
sudo ss -tulpn
```

Important observations from my EC2 instance:

| Port | Protocol | Process | Purpose |
|---:|---|---|---|
| 22 | TCP | sshd | SSH |
| 80 | TCP | nginx | HTTP |
| 53 | TCP/UDP | systemd-resolve | DNS |
| 68 | UDP | systemd-network | DHCP |
| 323 | UDP | chronyd | Time synchronisation |
| 34175 | TCP | containerd | Container runtime service |

Important output:

```text
tcp LISTEN 0 4096 0.0.0.0:22
tcp LISTEN 0 511  0.0.0.0:80
```

Key concepts:

- LISTEN: A service is waiting for incoming connections.
- 0.0.0.0: Listening on all IPv4 network interfaces.
- 127.0.0.1: Listening only on the local machine.
- TCP and UDP are transport-layer protocols.

---

## 5. Troubleshooting Network Connectivity

Scenario:

An application cannot connect to a database.

```text
Database IP: 10.0.1.50
Database Port: 3306
Error: Connection refused
```

A systematic troubleshooting approach:

1. Check basic network reachability using `ping`.
2. Check the routing decision using `ip route get 10.0.1.50`.
3. Check whether the database port is reachable using `nc -zv 10.0.1.50 3306`.
4. Inspect firewall rules, AWS Security Groups and Network ACLs.
5. Verify that the database service is running and listening on the expected interface and port.
6. Once connectivity is established, verify database credentials and permissions.

Important distinction:

- Ping tests ICMP reachability, not MySQL connectivity.
- Connection refused often means the destination or an intermediate device actively rejected the connection.
- A timeout can indicate dropped traffic, firewall restrictions or routing problems.
- Credentials should be investigated after basic connectivity is confirmed.

Useful commands:

```bash
ping -c 4 10.0.1.50

ip route get 10.0.1.50

nc -zv 10.0.1.50 3306
```

---

## 6. Putting Everything Together

Scenario:

```text
http://myapp.com:8080
```

What happens when a user enters this URL?

1. DNS resolution: The browser resolves `myapp.com` into an IP address.
2. IP address: The DNS resolver returns the destination IP.
3. TCP connection: The browser establishes a TCP connection with that IP.
4. Port: The connection targets port `8080`, where the application should be listening.
5. HTTP request: The browser sends an HTTP request over the established TCP connection.
6. HTTP response: The server processes the request and returns a response.

Because the URL uses HTTP rather than HTTPS, TLS encryption is not used.

---

## 7. Three Key Learnings

1. DNS translates domain names into IP addresses. The `dig` command helps inspect DNS records and TTL values.
2. CIDR and subnetting help divide networks, manage IP addresses and isolate resources.
3. Ports identify services running on a machine. Tools such as `ss` and `nc` help investigate network connectivity.

## Commands Practised

```bash
dig google.com

ip addr show

sudo ss -tulpn
```

**Day 15 completed: Networking Concepts – DNS, IP, Subnets and Ports.**
