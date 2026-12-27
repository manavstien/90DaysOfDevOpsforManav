# Day 30 – Docker Images & Container Lifecycle

## 1. Docker Images

A Docker image is a read-only template used to create containers. Multiple containers can be created from the same image.

### Images pulled and inspected

- nginx
- ubuntu
- alpine
- hello-world

### Image size comparison

| Image | Disk Usage | Content Size |
|---|---:|---:|
| Nginx | 244 MB | 66.9 MB |
| Ubuntu | 163 MB | 45.9 MB |
| Alpine | 13.1 MB | 3.97 MB |
| Hello World | 25.9 kB | 9.49 kB |

### Ubuntu vs Alpine

Ubuntu is a general-purpose Linux distribution with a broader collection of utilities and packages.

Alpine is designed to be minimal. It uses BusyBox for many common utilities and musl libc, making it significantly smaller.

Alpine can be useful for lightweight containers, although application compatibility and debugging requirements should also be considered.

## 2. Inspecting Images

Command:

`sudo docker image inspect nginx`

Important information obtained:
- Image ID and repository tags.
- Operating system and architecture.
- Environment variables.
- Default command and entrypoint.
- Exposed ports.
- Filesystem layer information.

### Important Nginx image details

- OS: Linux
- Architecture: amd64
- Exposed port: 80/tcp
- Entrypoint: `/docker-entrypoint.sh`
- Default command: `nginx -g daemon off;`
- Filesystem layers: 7

### Alpine image details

- OS: Linux
- Architecture: amd64
- Default command: `/bin/sh`
- Filesystem layers: 1

## 3. Docker Image Layers

Command:

`sudo docker image history nginx`

An image is built from filesystem layers and configuration metadata.

Nginx history showed:
- Debian base filesystem.
- Package installation.
- Configuration scripts copied into the image.
- Environment variables.
- Entrypoint and default command.

Alpine history showed a minimal base filesystem and its default command.

### What are image layers?

Layers represent filesystem changes made during image construction.

Docker uses layers for:

1. Reusability – multiple images can share common layers.
2. Caching – unchanged build steps can be reused.
3. Efficiency – only changed layers need to be rebuilt or transferred.
4. Storage optimisation – shared layers avoid unnecessary duplication.

### Why do some entries show 0B?

Instructions such as ENV, CMD, EXPOSE and ENTRYPOINT can change image configuration without adding filesystem data.

`docker image history` displays build-history entries, which are not necessarily one-to-one with filesystem layers.

### Layer caching example

When rebuilding a Java application image, unchanged Java installation and dependency layers can be reused if their build inputs remain unchanged. If only the application JAR changes, Docker can rebuild the changed JAR layer and subsequent dependent layers.

## 4. Container Lifecycle

Practised the complete lifecycle using an Alpine container named `lifecycle-test`.

| Stage | Command | Observed state |
|---|---|---|
| Create | `docker create` | Created |
| Start | `docker start` | Up |
| Pause | `docker pause` | Up (Paused) |
| Unpause | `docker unpause` | Up |
| Stop | `docker stop` | Exited |
| Restart | `docker restart` | Up |
| Kill | `docker kill` | Exited (137) |
| Remove | `docker rm` | Removed |

### Important distinctions

- Create prepares a container without starting it.
- Start launches a stopped container.
- Pause suspends its processes.
- Unpause resumes suspended processes.
- Stop requests graceful shutdown using SIGTERM by default, followed by SIGKILL if the grace period expires.
- Restart stops and starts the existing container.
- Kill sends SIGKILL by default.
- Remove deletes a stopped container.

## 5. Working with Running Containers

Created an Nginx container:

`sudo docker run -d --name day30-nginx -p 8082:80 nginx`

Accessed the welcome page at:

`http://localhost:8082`

### Logs

`sudo docker logs day30-nginx`

Displays existing container logs.

`sudo docker logs -f day30-nginx`

Continuously follows new log entries. Ctrl+C exits follow mode without stopping the container.

Observed:
- Nginx startup and configuration messages.
- Worker process creation.
- HTTP 200 response for the homepage.
- HTTP 404 for the missing favicon.

### Executing commands inside containers

Interactive shell:

`sudo docker exec -it day30-nginx sh`

Single command:

`sudo docker exec day30-nginx nginx -v`

Other commands practised:
- `whoami`
- `ls /usr/share/nginx/html`
- `cat /etc/os-release`

The Nginx image used Debian GNU/Linux 13 (Trixie).

## 6. Inspecting Containers

Command:

`sudo docker inspect day30-nginx`

Extracting the container IP:

`sudo docker inspect day30-nginx --format '{{(index .NetworkSettings.Networks "bridge").IPAddress}}'`

Extracting mounts:

`sudo docker inspect day30-nginx --format '{{json .Mounts}}'`

### Observed container details

| Property | Value |
|---|---|
| Container IP | 172.17.0.2 |
| Network | bridge |
| Gateway | 172.17.0.1 |
| Container port | 80/tcp |
| Host port | 8082 |
| Mounts | None |

The container had no volumes or bind mounts attached.

## 7. Docker Cleanup

Stopped all running containers:

`sudo docker stop $(sudo docker ps -q)`

Removed stopped containers:

`sudo docker container prune`

Removed unused images:

`sudo docker image prune -a`

Total reclaimed image space: **419.8 MB**

Checked Docker disk usage:

`sudo docker system df`

### Final output

| Resource | Total | Active | Size |
|---|---:|---:|---:|
| Images | 0 | 0 | 0 B |
| Containers | 0 | 0 | 0 B |
| Local Volumes | 0 | 0 | 0 B |
| Build Cache | 0 | 0 | 0 B |

## 8. Key Learnings

1. Docker images consist of reusable layers.
2. Image caching avoids rebuilding unchanged instructions.
3. Alpine is much smaller than Ubuntu because it has a minimal base filesystem.
4. Container lifecycle operations control the state of containers.
5. Logs help troubleshoot applications running inside containers.
6. Docker exec allows commands to be executed inside running containers.
7. Docker inspect provides detailed container configuration and networking information.
8. Docker prune commands help reclaim unused resources.

## 9. Practical Evidence Checklist

- [ ] Docker image listing and size comparison.
- [ ] Image inspection output.
- [ ] Docker image history.
- [ ] Container lifecycle status transitions.
- [ ] Nginx welcome page on port 8082.
- [ ] Nginx logs and real-time logs.
- [ ] Interactive and non-interactive exec.
- [ ] Container inspection showing IP, ports and mounts.
- [ ] Final Docker disk usage output.
