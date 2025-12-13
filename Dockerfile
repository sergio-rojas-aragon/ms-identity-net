# --------------------------------------------------------
# STAGE 1: Build (Etapa de Compilación)
# --------------------------------------------------------
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /app

COPY src/identity.api/*.csproj ./identity.api/

# COPY *.sln .

# COPY identity.api/*.csproj identity.api/

COPY src/identity.api/*.csproj ./identity.api/

RUN dotnet restore ./identity.api/identity.api.csproj
 

# Mueve la carpeta de trabajo al directorio del proyecto para la restauración
# WORKDIR /src/identity.api

# Copia el resto de los archivos del proyecto.
# COPY /src/identity.api/. .
COPY src/ ./src/


# Publica la aplicación. Se utiliza '--no-restore' porque ya se hizo el 'restore' arriba.
# El flag '-c Release' es crucial para producción.
# El flag '-o /app/publish' especifica el directorio de salida dentro del contenedor.
# RUN dotnet publish "identity.api.csproj" -c Release -o /app/publish --no-restore

RUN dotnet publish src/identity.api/identity.api.csproj \
    -c Release \
    -o /app/publish \
    /p:UseAppHost=false

# --------------------------------------------------------
# STAGE 2: Final (Etapa de Ejecución)
# Utiliza la imagen de ASP.NET Runtime (más pequeña y segura) para la ejecución.
# --------------------------------------------------------
# FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final

FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS runtime
WORKDIR /app

# Seguridad: crear usuario no root
RUN adduser --disabled-password --home /app appuser
USER appuser

# Copia los artefactos publicados del stage 'build' al stage 'final'.
COPY --from=build /app/publish .

# Exponer el puerto por defecto de ASP.NET Core
EXPOSE 8080

# Comando para ejecutar la aplicación.

ENTRYPOINT ["dotnet", "identity.api.dll"]