# User Identity


This project is maintained by Sergio Rojas

## Technologies used in the project:

- .NET 8
- C# 12
- Entity Framework Core
- ASP.NET Core
- PostgreSQL
- Docker
- Swagger / OpenAPI


## Getting Started

To run this project locally, follow these steps:

1. **Clone the repository:**
   
```bash
git clone
```

```bash
docker-compose up --build
```

```bash
docker run -d -p 5000:8080 --name user-identity user-identity:latest

```bash
docker run -d `
  -p 5000:8080 `
  -e ASPNETCORE_ENVIRONMENT=Development `
  --name user-identity `
  user-identity:latest
```


Para levantar nueva version:

paso 1:

```bash
docker rm -f user-identity
```

paso 2, construir la imagen

```bash
docker build -t user-identity:1.2.0 .
```

paso 3:
```bash
docker run -d `
  -p 5000:8080 `
  -e ASPNETCORE_ENVIRONMENT=Development `
  --name user-identity `
  user-identity:1.1.0
```

paso 3, b

```bash
docker compose up -d
```