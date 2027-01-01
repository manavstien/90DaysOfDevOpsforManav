

# Day 34 – Docker Compose: Real-World Multi-Container Apps

## 1. Objective

The objective was to build a production-like multi-container application using Docker Compose and understand service dependencies, healthchecks, restart policies, custom Dockerfiles, networks, volumes and scaling.

## 2. Application Architecture

Built a three-service application:

- **Flask:** Python web application.
- **PostgreSQL:** Relational database.
- **Redis:** In-memory cache.

All three services were managed using Docker Compose.

Application URL: `http://localhost:8087`

## 3. Task 1 – Building a Multi-Container Application

Created a Flask application that checks connectivity with PostgreSQL and Redis.

Created the following files:

- `app.py`
- `requirements.txt`
- `Dockerfile`
- `docker-compose.yml`

Dependencies installed:

- Flask
- psycopg2-binary
- Redis

Successfully started all three containers and verified that Flask could communicate with both PostgreSQL and Redis.

## 4. Task 2 – depends_on and Healthchecks

Initially used basic `depends_on`, which controls service startup order but does not guarantee application readiness.

Added a PostgreSQL healthcheck:

```yaml
healthcheck:
  test: ["CMD-SHELL", "pg_isready -U devopsuser -d devopsdb"]
  interval: 5s
  timeout: 3s
  retries: 5
  start_period: 5s
```

Updated the web service dependency:

```yaml
depends_on:
  db:
    condition: service_healthy
  cache:
    condition: service_started
```

Verified PostgreSQL health using:

```bash
sudo docker inspect --format='{{json .State.Health}}' day34-db
```

Result: PostgreSQL reported `healthy` and was accepting connections.

**Learning:** `service_healthy` ensures the dependent service waits for the database healthcheck to pass.

## 5. Task 3 – Restart Policies

Explored Docker restart policies:

| Policy | Behaviour |
|---|---|
| no | No automatic restart |
| always | Always restart after container exits |
| on-failure | Restart after unsuccessful exit |
| unless-stopped | Restart unless manually stopped |

Configured `restart: always` and experimented with killing the database container.

Also changed the policy to `restart: on-failure` and tested an unexpected main-process termination using:

```bash
sudo docker exec day34-db sh -c 'kill -9 1'
```

Verified that PostgreSQL came back up.

**Learning:** Restart policies help recover services after unexpected process failures. Manual container stops and process crashes can have different restart behaviour.

## 6. Task 4 – Custom Dockerfiles

Used a custom Dockerfile instead of a pre-built application image.

Dockerfile:

```dockerfile
FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

EXPOSE 5000

CMD ["python", "app.py"]
```

Modified the Flask application's heading and rebuilt the image using:

```bash
sudo docker compose up -d --build
```

Verified the updated heading in the browser.

**Learning:** Docker Compose can build custom application images directly from Dockerfiles.

## 7. Task 5 – Networks, Volumes and Labels

### Custom Network

Created an explicit bridge network:

```yaml
networks:
  day34_network:
    driver: bridge
```

Verified using:

```bash
sudo docker network ls
```

Network created:

`day-34_day34_network`

### Named Volume

Configured persistent PostgreSQL storage:

```yaml
volumes:
  postgres_data:
```

Mounted at:

`/var/lib/postgresql/data`

Verified using:

```bash
sudo docker volume ls
```

Volume created:

`day-34_postgres_data`

### Docker Labels

Added:

```yaml
labels:
  project: day34-devops
  environment: learning
```

Verified using:

```bash
sudo docker inspect --format='{{json .Config.Labels}}' day34-web
```

**Learning:** Networks enable service communication, volumes preserve data, and labels provide metadata for organizing Docker resources.

## 8. Task 6 – Scaling (Bonus)

Attempted to scale the Flask application:

```bash
sudo docker compose up -d --scale web=3
```

Initially removed the fixed `container_name` from the web service because fixed container names prevent scaling.

Encountered the following error:

```text
Bind for 0.0.0.0:8087 failed:
port is already allocated
```

### Why did this happen?

All replicas attempted to bind to the same host port `8087`.

Multiple containers cannot bind to the same host IP and port combination.

### How can this be solved?

A reverse proxy or load balancer such as Nginx can receive incoming requests and distribute them across multiple Flask replicas.

Restored the application to one replica:

```bash
sudo docker compose up -d --scale web=1
```

Verified that all three services were running.

## 9. Important Commands Practiced

| Command | Purpose |
|---|---|
| `docker compose up -d --build` | Build and start services |
| `docker compose down` | Stop and remove containers |
| `docker compose ps` | Check service status |
| `docker compose logs` | View container logs |
| `docker compose config` | Validate Compose configuration |
| `docker inspect` | Inspect container configuration |
| `docker network ls` | List Docker networks |
| `docker volume ls` | List Docker volumes |
| `docker compose up --scale web=3` | Scale web service |

## 10. Key Learnings

1. Docker Compose simplifies multi-container application management.
2. Healthchecks verify whether services are ready.
3. `depends_on` with `service_healthy` improves startup sequencing.
4. Restart policies provide automatic recovery from failures.
5. Custom Dockerfiles allow applications to be packaged into Docker images.
6. Named volumes preserve database data.
7. Explicit networks allow containers to communicate.
8. Labels help organize Docker resources.
9. Scaling requires careful port management.
10. Load balancers help distribute traffic across application replicas.

## 11. Conclusion

Day 34 provided practical experience with advanced Docker Compose concepts.

I successfully built and deployed a Flask, PostgreSQL and Redis application, configured healthchecks and restart policies, rebuilt custom images, created named networks and volumes, and experimented with scaling.

The biggest takeaway was understanding that running multiple containers is only one part of deployment. Managing their dependencies, availability, persistence and scalability is equally important.

