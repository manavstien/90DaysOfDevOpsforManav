# Day 14 – Networking Fundamentals & Hands-on Checks

## Objective

Understand fundamental networking concepts and practise Linux commands used for network troubleshooting.

Topics covered:
- OSI and TCP/IP models
- IP addressing and connectivity
- Network path tracing
- Listening ports and services
- DNS resolution
- HTTP connectivity
- Active network connections

---

## 1. OSI Model vs TCP/IP Model

### OSI Model – 7 Layers

| Layer | Name | Function |
|---|---|---|
| 7 | Application | Network services used by applications |
| 6 | Presentation | Data formatting, encoding and encryption |
| 5 | Session | Establishes and manages communication sessions |
| 4 | Transport | Reliable or connectionless data transfer |
| 3 | Network | IP addressing and routing |
| 2 | Data Link | MAC addressing and local network communication |
| 1 | Physical | Physical transmission of data |

### TCP/IP Model – 4 Layers

| Layer | Function |
|---|---|
| Application | Application protocols such as HTTP, HTTPS and DNS |
| Transport | TCP and UDP communication |
| Internet | IP addressing and routing |
| Link | Local network communication and physical transmission |

### Where networking protocols fit

- HTTP/HTTPS and DNS – Application layer.
- TCP/UDP – Transport layer.
- IP – Internet/Network layer.
- Ethernet – Link/Data Link layer.

### Real-world example

When executing:

```bash
curl https://example.com
```

- DNS resolves the domain name into an IP address.
- TCP establishes a connection.
- TLS secures the HTTPS communication.
- HTTP handles the request and response.
- IP handles packet addressing and routing.

---

## 2. Identifying the Machine's IP Address

Commands used:

```bash
hostname -I
ip addr show
```

Output from `hostname -I`:

```text
172.31.32.229 172.17.0.1
```

### Observations

| IP address | Interface | Purpose |
|---|---|---|
| 172.31.32.229 | ens5 | EC2 private IP |
| 172.17.0.1 | docker0 | Docker bridge IP |
| 127.0.0.1 | lo | Loopback address |

Additional observations:

- `ens5` is the primary EC2 network interface.
- `docker0` is the Docker virtual network bridge.
- `127.0.0.1` is used for communication within the same machine.
- The EC2 primary interface had a `/20` network prefix.

---

## 3. Testing Network Reachability

Command:

```bash
ping -c 4 google.com
```

Output summary:

```text
4 packets transmitted, 4 received, 0% packet loss

rtt min/avg/max/mdev =
11.760/11.764/11.774/0.005 ms
```

### Observations

- All four packets received responses.
- Packet loss was 0%.
- Average latency was approximately 11.764 ms.
- DNS successfully resolved `google.com`.

**Learning:** Ping uses ICMP to test network reachability and measure round-trip time.

---

## 4. Tracing the Network Path

Command:

```bash
traceroute google.com
```

The command was initially unavailable and was installed before running the test.

Output summary:

```text
1  242.8.132.135 / 242.8.132.7 / 242.8.133.129
2  240.3.96.0
3  173.194.124.194
4  173.194.222.113
```

### Observations

- The destination was reached in four hops.
- Each hop represents a responding network device along the route.
- Response times were approximately 2–12 ms.
- The final hop resolved to a Google server.

**Learning:** Traceroute helps identify the network path between a source and destination and can help investigate routing delays or non-responsive hops.

---

## 5. Identifying Listening Ports

Command:

```bash
sudo ss -tulpn
```

Important services identified:

| Service | Protocol | Port | Purpose |
|---|---|---|---|
| Nginx | TCP | 80 | HTTP |
| SSH | TCP | 22 | Remote server access |
| containerd | TCP | 40641 | Container runtime |
| systemd-resolve | TCP/UDP | 53 | DNS resolution |
| chronyd | UDP | 323 | Time synchronisation |

### Important options

- `-t` – TCP sockets.
- `-u` – UDP sockets.
- `-l` – Listening sockets.
- `-p` – Process information.
- `-n` – Numeric addresses and ports.

### Important observations

- `LISTEN` indicates a service waiting for incoming TCP connections.
- `0.0.0.0` means listening on all IPv4 interfaces.
- `127.0.0.1` means listening only on localhost.
- Port 80 was being used by Nginx.
- Port 22 was being used by SSH.

---

## 6. Port Probe and HTTP Check

### Testing TCP connectivity

Commands:

```bash
nc -zv localhost 80
nc -zv localhost 22
```

Output:

```text
Connection to localhost 80 port [tcp/http] succeeded!
Connection to localhost 22 port [tcp/ssh] succeeded!
```

**Observation:** Both Nginx and SSH accepted local TCP connections.

### Testing HTTP response

Command:

```bash
curl -I http://localhost
```

Important response headers:

```text
HTTP/1.1 200 OK
Server: nginx/1.24.0 (Ubuntu)
Content-Type: text/html
Content-Length: 615
Connection: keep-alive
```

**Observation:**

- Nginx successfully responded to the HTTP request.
- HTTP status was `200 OK`.
- The response contained HTML content.

**Learning:** A listening port does not necessarily mean the application is functioning correctly. `curl` helps verify the actual HTTP response.

---

## 7. DNS Resolution

Commands:

```bash
dig google.com
nslookup google.com
cat /etc/resolv.conf
```

### Observations

- DNS query status: `NOERROR`.
- Google returned multiple IPv4 and IPv6 addresses.
- One returned IPv4 address was `142.251.1.100`.
- DNS query time reported by `dig`: 0 ms.
- The DNS server used was `127.0.0.53`.

### Understanding the DNS resolver

The address `127.0.0.53` is the local DNS stub resolver managed by `systemd-resolved`.

The resolution process:

1. An application requests the IP address of a domain.
2. The local resolver receives the query.
3. The resolver forwards or handles the lookup using its upstream DNS configuration.
4. The resulting IP address is returned to the application.

The `/etc/resolv.conf` file indicated that it was managed by `systemd-resolved`.

**Learning:** DNS translates human-readable domain names into IP addresses.

---

## 8. Network Connections Snapshot

Initially attempted:

```bash
netstat -an | head
```

The command was unavailable because `net-tools` was not installed.

Used its modern alternative:

```bash
sudo ss -tan
```

Important observations:

- 7 LISTEN entries were displayed.
- 1 ESTABLISHED entry was displayed.
- Nginx was listening on port 80.
- SSH was listening on port 22.
- An active SSH connection was visible.

### Common TCP states

| State | Meaning |
|---|---|
| LISTEN | Waiting for incoming connections |
| ESTABLISHED | Active TCP connection |
| TIME_WAIT | Connection closed and awaiting cleanup |
| CLOSE_WAIT | Remote side closed its connection; local side has not fully closed |

**Learning:** `ss` provides information about current network sockets and connections. It is a useful modern alternative to `netstat`.

---

## 9. Important Commands Cheat Sheet

| Command | Purpose |
|---|---|
| `hostname -I` | Display machine IP addresses |
| `ip addr show` | Inspect network interfaces |
| `ping -c 4 google.com` | Test reachability |
| `traceroute google.com` | Trace network path |
| `sudo ss -tulpn` | Identify listening services and ports |
| `nc -zv localhost 80` | Test TCP port connectivity |
| `curl -I http://localhost` | Inspect HTTP response headers |
| `dig google.com` | Perform DNS lookup |
| `nslookup google.com` | Resolve domain names |
| `cat /etc/resolv.conf` | Inspect resolver configuration |
| `sudo ss -tan` | Inspect TCP connections |

---

## 10. Key Learnings

1. Understood the OSI and TCP/IP networking models and where common protocols fit.
2. Learned to inspect IP addresses, test connectivity and trace network paths.
3. Practised identifying listening ports, testing TCP connections, checking HTTP responses and troubleshooting DNS.

## Conclusion

Day 14 provided hands-on experience with networking fundamentals using an Ubuntu EC2 instance.

I practised essential commands including `ip`, `ping`, `traceroute`, `ss`, `nc`, `curl`, `dig` and `nslookup`.

These commands are useful for troubleshooting connectivity issues, identifying listening services, checking DNS resolution and investigating application availability in real-world DevOps environments.
