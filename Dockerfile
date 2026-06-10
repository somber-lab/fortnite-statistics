FROM mcr.microsoft.com/dotnet/sdk:6.0 AS build
WORKDIR /app

# Variables recogidas como argumentos
ARG SOURCE_NUGET_GROUP
ARG USER_NUGET
ARG PASS_NUGET
ARG ASSEMBLY_NAME

ENV ASSEMBLY_NAME=$ASSEMBLY_NAME
RUN echo $ASSEMBLY_NAME > assembly_name.file

# Crea NuGet.Config con acceso a nexus
RUN dotnet new nugetconfig
RUN dotnet nuget add source $SOURCE_NUGET_GROUP -n Nexus -u $USER_NUGET -p $PASS_NUGET --store-password-in-clear-text --configfile nuget.config

# Copia el archivo del proyecto y restaura las dependencias
COPY . .
RUN dotnet restore

# Copia todos los archivos del proyecto y compila la aplicacin
RUN dotnet build -c Release -o out



# Utiliza una imagen m�s ligera para la ejecuci�n
FROM mcr.microsoft.com/dotnet/aspnet:6.0 AS runtime
WORKDIR /app

COPY --from=build /app/out ./
COPY --from=build /app/assembly_name.file ./

RUN ASSEMBLY_NAME=$(cat assembly_name.file)
ENV ASSEMBLY_NAME=$ASSEMBLY_NAME

# Expone el  puerto en el que se ejecutar� la aplicaci�n
EXPOSE 80
EXPOSE 443

# Ejecuta la aplicaci�n
ENTRYPOINT dotnet $(cat assembly_name.file)


