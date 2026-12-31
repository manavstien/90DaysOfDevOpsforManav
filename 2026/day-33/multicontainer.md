

# Day 33 – Docker Compose: Multi-Container Basics

## 1. Introduction

Docker Compose is a tool used to define and manage multi-container Docker applications.

Instead of running multiple `docker run` commands individually, we can define all services, networks, volumes, and configurations inside a single YAML file called `docker-compose.yml`.

With Docker Compose, we can start and stop an entire application using simple commands.

## 2. Why Docker Compose?

Without Docker Compose:
- Each container needs to be started separately.
- Networking between containers needs additional configuration.
- Environment variables must be managed individually.
- Managing multiple containers becomes complicated.

With Docker Compose:
- Multiple containers can be managed together.
- Containers communicate using service names.
- Networks are automatically created.
- Volumes can persist data.
- Configuration is maintained in one YAML file.

## 3. Important Docker Compose Concepts

### A. Services

A service represents an individual application component running inside a container.

Examples:
- Nginx
- WordPress
- MySQL
- Redis

### B. Networks

Docker Compose automatically creates a default network for services in the same Compose project.

Containers can communicate using their service names.

Example:

`WORDPRESS_DB_HOST=db:3306`

Here:
- `db` is the MySQL service name.
- `3306` is the MySQL container port.

### C. Volumes

Volumes are used to persist data even when containers are removed or recreated.

Example:

`mysql_data:/var/lib/mysql`

This ensures MySQL data is not lost when the container is recreated.

### D. Environment Variables

Environment variables allow us to configure containers without hardcoding values directly into the Compose file.

Example:

`MYSQL_DATABASE=${MYSQL_DATABASE}`

Values can be maintained inside a `.env` file.

## 4. Docker Compose Commands Practiced

| Command | Purpose |
|---|---|
| `docker compose up -d` | Start services in detached mode |
| `docker compose down` | Stop and remove containers and default network |
| `docker compose stop` | Stop running services |
| `docker compose start` | Start stopped services |
| `docker compose ps` | List Compose services |
| `docker compose logs` | View service logs |
| `docker compose build` | Build service images |
| `docker compose pull` | Pull service images |
| `docker compose exec` | Execute commands inside a running service |
| `docker compose config` | Validate and display resolved configuration |

## 5. Practical Exercises Completed

### Exercise 1: Nginx with Docker Compose

- Created a Compose configuration for Nginx.
- Started the service using Docker Compose.
- Accessed Nginx through port `8085`.
- Observed automatic network creation.

### Exercise 2: WordPress and MySQL

Created a multi-container application consisting of:

1. WordPress application.
2. MySQL database.

Configuration:
- WordPress exposed on port `8086`.
- MySQL service name: `db`.
- Database connection: `db:3306`.
- Named volume: `mysql_data`.

### Exercise 3: Container Communication

Verified that WordPress could communicate with MySQL using the service name `db` rather than an IP address.

This demonstrated Docker Compose's internal service discovery.

### Exercise 4: Data Persistence

- Created a WordPress post and comments.
- Stopped and restarted the containers.
- Took the application down and brought it up again.
- Verified that the previously created post and comments were still available.

This demonstrated the importance of named volumes.

### Exercise 5: Environment Variables

Practiced using `.env` file substitution.

Verified:
- `MYSQL_DATABASE=wordpress`
- `WORDPRESS_DB_HOST=db:3306`

Also confirmed that `.env` and `.env.*` files are excluded through `.gitignore`.

### Exercise 6: Image Management

Practiced:
- `docker compose build`
- `docker compose pull`

Observed that the build command had no services to build when the configuration did not contain a `build` definition.

## 6. Important Learnings

1. Docker Compose simplifies multi-container application management.
2. Services within the same Compose network can communicate using service names.
3. Named volumes provide persistent storage.
4. Environment variables help separate configuration from application definitions.
5. `stop` and `start` control existing containers without removing them.
6. `down` removes containers and the default network but does not normally remove named volumes.
7. `build` requires a service with a build configuration.
8. `pull` downloads images specified in the Compose configuration.

## 7. Conclusion

Day 33 helped me understand how multiple Docker containers work together as a single application.

I learned how to configure services, establish communication between containers, manage environment variables, and preserve database data using named volumes.

Docker Compose makes deploying and managing multi-container applications significantly easier and more organized.

