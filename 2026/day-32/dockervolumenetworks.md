

# Day 32 – Docker Volumes & Networking

## Objective

Understand Docker data persistence and container networking by performing practical experiments with PostgreSQL, named volumes, bind mounts, default bridge networks and custom bridge networks.

## Task 1 – Understanding Data Loss Without Volumes

Started a PostgreSQL container without explicitly attaching a named volume.

```bash
sudo docker run -d \
  --name pg-no-volume \
  -e POSTGRES_USER=devuser \
  -e POSTGRES_PASSWORD=devpass \
  -e POSTGRES_DB=devdb \
  postgres:16-alpine
```

Created an `employees` table and inserted three records:

```sql
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    role VARCHAR(100)
);

INSERT INTO employees (name, role)
VALUES
('Manav', 'DevOps Engineer'),
('Alex', 'Developer'),
('John', 'System Administrator');

SELECT * FROM employees;
```

The records were successfully created.

Stopped and removed the container, then launched a new PostgreSQL container with the same configuration.

On executing:

```sql
SELECT * FROM employees;
```

Received:

```text
ERROR: relation "employees" does not exist
```

**Learning:**

- Containers have their own writable filesystem layer.
- Removing a container deletes its writable layer.
- Data stored only inside that layer is lost when the container is removed.
- Stopping a container alone does not delete its data.

## Task 2 – Docker Named Volumes

Created a named volume:

```bash
sudo docker volume create pg-data
```

Inspected available volumes:

```bash
sudo docker volume ls
sudo docker volume inspect pg-data
```

Started PostgreSQL with the named volume attached:

```bash
sudo docker run -d \
  --name pg-with-volume \
  -e POSTGRES_USER=devuser \
  -e POSTGRES_PASSWORD=devpass \
  -e POSTGRES_DB=devdb \
  -v pg-data:/var/lib/postgresql/data \
  postgres:16-alpine
```

Created the employees table and inserted the same three records.

Stopped and removed the container without deleting the volume.

Started a new container using the same named volume.

```bash
sudo docker run -d \
  --name pg-with-volume-new \
  -e POSTGRES_USER=devuser \
  -e POSTGRES_PASSWORD=devpass \
  -e POSTGRES_DB=devdb \
  -v pg-data:/var/lib/postgresql/data \
  postgres:16-alpine
```

**Additional experiment – Anonymous volumes:**

Discovered that the PostgreSQL image automatically creates anonymous volumes for its declared data directory when no explicit volume is supplied.

Observed two randomly named anonymous volumes using:

```bash
sudo docker volume ls
sudo docker volume inspect <volume-name>
```

Experimented by mounting the second anonymous volume into a new PostgreSQL container. The original three employee records were successfully recovered.

**Learning:**

- Named volumes are explicitly created and have user-defined names.
- Anonymous volumes receive automatically generated identifiers.
- Both types can preserve data independently of a container.
- Anonymous volumes can also be explicitly reused.
- Removing a container does not automatically remove its associated volumes.
- `docker rm -v` can remove anonymous volumes associated with a container.

## Task 3 – Docker Bind Mounts

Created a host directory containing an `index.html` file.

Started an Nginx container using a bind mount:

```bash
sudo docker run -d \
  --name bind-mount-nginx \
  -p 8084:80 \
  -v "$(pwd)":/usr/share/nginx/html:ro \
  nginx:alpine
```

Accessed the website through:

`http://localhost:8084`

Modified the HTML file directly on the Ubuntu host and refreshed the browser.

The updated website appeared immediately without rebuilding the image or restarting the container.

**Learning:**

- Bind mounts connect a specific host directory to a container directory.
- Changes made on the host are reflected inside the container.
- Bind mounts are useful for development and sharing configuration or application files.
- `:ro` makes the mounted directory read-only from the container's perspective.

### Named Volume vs Bind Mount

| Feature | Named Volume | Bind Mount |
|---|---|---|
| Storage location | Managed by Docker | Chosen host directory |
| Creation | Docker volume create | Uses existing host path |
| Management | Docker manages storage | User manages host files |
| Common use | Database persistence | Development and file sharing |

## Task 4 – Docker Networking Basics

Listed Docker networks:

```bash
sudo docker network ls
```

Inspected the default bridge:

```bash
sudo docker network inspect bridge
```

Observed:

- Network driver: bridge
- Subnet: `172.17.0.0/16`
- Gateway: `172.17.0.1`
- Host bridge interface: `docker0`

Two Alpine containers were started on the default bridge:

```bash
sudo docker run -dit --name bridge-a alpine:latest sleep 3600
sudo docker run -dit --name bridge-b alpine:latest sleep 
