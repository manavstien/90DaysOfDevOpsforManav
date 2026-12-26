# Day 29 – Introduction to Docker

## 1. What is Docker?

Docker is a containerisation platform that packages an application and its dependencies into a portable unit called a container.

A container provides an isolated environment in which an application can run consistently across different systems.

### Why Docker?
- Consistent application environments.
- Lightweight compared to virtual machines.
- Faster startup.
- Application isolation.
- Easier deployment and scaling.

## 2. Containers vs Virtual Machines

| Virtual Machines | Containers |
|---|---|
| Run a separate guest OS | Share the host OS kernel |
| More resource-intensive | Lightweight |
| Generally slower startup | Generally faster startup |
| Managed by a hypervisor | Managed by a container runtime |

## 3. Docker Architecture

- **Docker Client:** Accepts commands such as `docker run`.
- **Docker Daemon:** Background service that manages containers, images, networks and volumes.
- **Docker Image:** Read-only template used to create containers.
- **Docker Container:** Running instance of an image.
- **Docker Registry:** Stores and distributes images. Docker Hub is a popular public registry.

### Docker workflow

When running `docker run nginx`:
1. Docker Client sends the request to Docker Daemon.
2. Daemon checks whether the image exists locally.
3. If missing, it pulls the image from Docker Hub.
4. Daemon creates and starts a container.
5. The application runs inside the container.

## 4. Docker Installation

Environment: Ubuntu 26.04.1 LTS (Resolute Raccoon), amd64.

Installed Docker Engine using the official Docker APT repository.

Packages installed:
- docker-ce
- docker-ce-cli
- containerd.io
- docker-buildx-plugin
- docker-compose-plugin

## 5. First Container – Hello World

Command:

`sudo docker run hello-world`

Observations:
- Docker downloaded the image because it was not available locally.
- Docker created a container from the image.
- The container displayed the successful installation message.
- Running the command again reuses the local image but creates a new container.

## 6. Running an Nginx Container

Command:

`sudo docker run -d --name my-nginx -p 8081:80 nginx`

Explanation:
- `-d`: Runs the container in detached mode.
- `--name`: Assigns a custom container name.
- `-p 8081:80`: Maps host port 8081 to container port 80.
- `nginx`: Image used to create the container.

Accessed the Nginx welcome page through:

`http://localhost:8081`

The first attempt using port 8080 failed because a Java process was already listening on that port. Switching to 8081 resolved the conflict.

## 7. Interactive Ubuntu Container

Command:

`sudo docker run -it --name my-ubuntu ubuntu bash`

Commands practised inside the container:
- `cat /etc/os-release`
- `pwd`
- `ls`
- `exit`

Observed that the container had its own filesystem and directory structure while sharing the host's Linux kernel.

## 8. Managing Containers

| Command | Purpose |
|---|---|
| `sudo docker ps` | Lists running containers |
| `sudo docker ps -a` | Lists all containers |
| `sudo docker stop my-nginx` | Stops a container |
| `sudo docker rm my-nginx` | Removes a container |
| `sudo docker logs my-nginx` | Displays container logs |
| `sudo docker exec my-nginx nginx -v` | Executes a command inside a running container |
| `sudo docker exec -it my-nginx sh` | Opens an interactive shell inside a running container |

### Important observations

- `docker ps` only displays running containers.
- `docker ps -a` also displays stopped containers.
- Exiting an interactive shell stops that container but does not automatically remove it.
- Removing a container does not remove its image.
- `docker exec` runs a command inside an already-running container.

## 9. Nginx Logs and Inspection

Used:

`sudo docker logs my-nginx`

Observed:
- Nginx startup and configuration messages.
- Worker process creation.
- HTTP 200 response when the welcome page was accessed.
- HTTP 404 for the missing favicon.ico.

Checked the installed version:

`sudo docker exec my-nginx nginx -v`

Output: nginx/1.31.11

## 10. Cleanup

Stopped and removed the practice containers:
- my-nginx
- my-ubuntu
- festive_ganguly

Final verification:

`sudo docker ps -a`

Result: No containers remained.

Docker images were retained locally.

## 11. Key Learnings

1. Docker images are templates; containers are instances created from images.
2. Containers share the host kernel but maintain isolated environments.
3. Docker Hub is a registry for downloading and sharing images.
4. Port mapping allows applications inside containers to be accessed from the host.
5. Detached mode runs containers in the background.
6. Docker logs and exec are useful for troubleshooting and inspecting containers.
7. Containers and images are separate resources and have independent lifecycles.

## 12. Practical Evidence Checklist

- [ ] Docker installation and Hello World output.
- [ ] Nginx welcome page at localhost:8081.
- [ ] Running container shown through docker ps.
- [ ] Ubuntu interactive container output.
- [ ] Docker logs and Nginx version output.
- [ ] Final empty docker ps -a output.

Screenshots should be captured and added separately.
