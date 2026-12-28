

# Day 31 – Dockerfile: Build Your Own Images

## Objective
Learn how to create custom Docker images using Dockerfiles, understand Dockerfile instructions, experiment with CMD and ENTRYPOINT, build a custom website image, use `.dockerignore`, and understand Docker build cache optimisation.

## Task 1 – Create the First Custom Image

Created a Dockerfile using Ubuntu as the base image.

**Dockerfile:**
```dockerfile
FROM ubuntu:latest
RUN apt-get update && apt-get install -y curl
CMD ["echo", "Hello from my custom image!"]
```

**Build:**
```bash
sudo docker build -t my-ubuntu:v1 .
```

**Run:**
```bash
sudo docker run my-ubuntu:v1
```

**Output:**
```text
Hello from my custom image!
```

**Learning:**
- `FROM` specifies the base image.
- `RUN` executes commands during image building.
- `CMD` specifies the default command executed when a container starts.

## Task 2 – Explore Dockerfile Instructions

Created another Dockerfile to understand commonly used instructions.

**Dockerfile:**
```dockerfile
FROM ubuntu:latest
RUN apt-get update && apt-get install -y curl
WORKDIR /app
COPY message.txt .
EXPOSE 8080
CMD ["cat", "message.txt"]
```

**Build and run:**
```bash
sudo docker build -t my-second-image:v1 .
sudo docker run my-second-image:v1
```

**Output:**
```text
This file was copied into my custom Docker image!
```

**Learning:**

| Instruction | Purpose |
|---|---|
| FROM | Defines the base image |
| RUN | Executes build-time commands |
| WORKDIR | Sets the working directory |
| COPY | Copies files into the image |
| EXPOSE | Documents the container port |
| CMD | Defines the default startup command |

Note: `EXPOSE` does not publish a port to the host. Port publishing requires `-p` during `docker run`.

## Task 3 – CMD vs ENTRYPOINT

### CMD experiment

```dockerfile
FROM ubuntu:latest
CMD ["echo", "hello"]
```

Running the image without additional arguments prints `hello`.

Overriding the default command:

```bash
sudo docker run cmd-demo:v1 echo "hello from custom command"
```

The supplied command replaces CMD.

### ENTRYPOINT experiment

```dockerfile
FROM ubuntu:latest
ENTRYPOINT ["echo"]
```

Running:

```bash
sudo docker run entrypoint-demo:v1 "hello from entrypoint"
```

Output:
```text
hello from entrypoint
```

**Difference:**
- CMD provides a default command or arguments that can be overridden.
- ENTRYPOINT defines the executable that normally remains fixed.
- Arguments supplied to `docker run` are passed to ENTRYPOINT.

They can also be combined:

```dockerfile
ENTRYPOINT ["echo"]
CMD ["hello"]
```

## Task 4 – Build a Custom Nginx Website

Created a static HTML website and packaged it into a custom Nginx image.

**index.html:**
```html
<!DOCTYPE html>
<html>
<head>
    <title>My First Docker Website</title>
</head>
<body>
    <h1>Hello from my custom Docker image!</h1>
    <p>Day 31 - Building my own Docker images.</p>
    <p>90 Days of DevOps Journey</p>
</body>
</html>
```

**Dockerfile:**
```dockerfile
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
```

**Build:**
```bash
sudo docker build -t my-website:v1 .
```

**Run:**
```bash
sudo docker run -d --name my-website-container -p 8083:80 my-website:v1
```

Opened `http://localhost:8083` and successfully viewed the custom website.

**Learning:**
- Nginx can serve static HTML files from a container.
- Custom content can be copied into the image during the build.
- Port mapping connects a host port to a container port.

## Task 5 – Use .dockerignore

Created a `.dockerignore` file to exclude unnecessary files from the Docker build context.

**.dockerignore:**
```text
node_modules
.git
*.md
.env
```

Created test files and used a temporary test Dockerfile:

```dockerfile
FROM nginx:alpine
COPY . /usr/share/nginx/html/
```

Built the test image and inspected its contents:

```bash
sudo docker build -t my-website-ignore-test:v1 .
sudo docker run --rm my-website-ignore-test:v1 sh -c "ls -la /usr/share/nginx/html"
```

**Observed:**
- `index.html` was present.
- `.env` was absent.
- `test.md` was absent.

**Learning:** `.dockerignore` prevents matching files from being sent as part of the Docker build context. It helps reduce unnecessary context, improve build efficiency, and avoid accidentally including sensitive files.

## Task 6 – Understand Docker Build Cache

Modified `message.txt` and rebuilt the image:

```bash
sudo docker build -t my-second-image:v1 .
```

**Observed build output:**
```text
CACHED [2/4] RUN apt-get update && apt-get install -y curl
CACHED [3/4] WORKDIR /app
[4/4] COPY message.txt .
```

**Learning:**
- Docker caches build layers.
- Unchanged instructions and their inputs can reuse cached layers.
- Changing a file used by COPY causes that layer to rebuild.
- Frequently changing application files should generally be copied later in the Dockerfile.
- Stable and expensive dependency installation steps should generally come earlier.

## Key Takeaways

1. Dockerfiles automate the creation of custom images.
2. Base images provide the starting environment.
3. RUN, COPY, WORKDIR, EXPOSE and CMD serve different purposes.
4. CMD and ENTRYPOINT have different execution behaviours.
5. Custom static websites can be packaged and served using Nginx.
6. `.dockerignore` keeps unwanted files out of the build context.
7. Docker build cache makes repeated builds faster.
8. Dockerfile instruction ordering affects build efficiency.

**Day 31 Status:** Practical exercises completed.

