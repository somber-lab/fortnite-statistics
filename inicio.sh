#!/bin/sh

USER_NUGET="moi"
PASS_NUGET="s3mi3lfo"
SOURCE_NUGET_GROUP="https://nexus.somber.es/repository/nuget-group/index.json"

SOURCE_REGISTRY=registry.somber.es
USER_REGISTRY=moi
PASS_REGISTRY=s3mi3lfo

SOURCE_DOCKER=docker.somber.es
USER_DOCKER=moi
PASS_DOCKER=s3mi3lfo



# VARIABLES
path_service=FortniteStatisticsService
port_api=8456   
path_api=FortniteStatisticsApi



# SERVICE
info_service=$(./get_project_info.sh $path_service) && eval $info_service 

# construye la imagen y le agrega el tag del repositorio docker hosted de nexus
docker build --build-arg ASSEMBLY_NAME=$ASSEMBLY_NAME --build-arg SOURCE_NUGET_GROUP=$SOURCE_NUGET_GROUP --build-arg USER_NUGET=$USER_NUGET --build-arg PASS_NUGET=$PASS_NUGET -t $SOURCE_REGISTRY/$IMAGE_NAME -f Dockerfile .

#login en el repositorio docker hosted de nexus, sube la imagen y la borra
docker login -u $USER_REGISTRY -p $PASS_REGISTRY $SOURCE_REGISTRY
docker push $SOURCE_REGISTRY/$IMAGE_NAME
docker image rm $SOURCE_REGISTRY/$IMAGE_NAME

# elimina el contenedor basado en esta imagen si existe
docker rm -f $CONTAINER_NAME 2>/dev/null || true

# login en el repositorio docker group y crea contenedor con ella
docker login -u $USER_DOCKER -p $PASS_DOCKER $SOURCE_DOCKER
docker pull $SOURCE_DOCKER/$IMAGE_NAME
docker run -d --name $CONTAINER_NAME --restart=unless-stopped $SOURCE_DOCKER/$IMAGE_NAME



#API
info_api=$(./get_project_info.sh $path_api) && eval $info_api 

# construye la imagen y le agrega el tag del repositorio docker hosted de nexus
docker build --build-arg ASSEMBLY_NAME=$ASSEMBLY_NAME --build-arg SOURCE_NUGET_GROUP=$SOURCE_NUGET_GROUP --build-arg USER_NUGET=$USER_NUGET --build-arg PASS_NUGET=$PASS_NUGET -t $SOURCE_REGISTRY/$IMAGE_NAME -f Dockerfile .

#login en el repositorio docker hosted de nexus, sube la imagen y la borra
docker login -u $USER_REGISTRY -p $PASS_REGISTRY $SOURCE_REGISTRY
docker push $SOURCE_REGISTRY/$IMAGE_NAME
docker image rm $SOURCE_REGISTRY/$IMAGE_NAME

# elimina el contenedor basado en esta imagen si existe
docker rm -f $CONTAINER_NAME 2>/dev/null || true

# login en el repositorio docker group y crea contenedor con ella
docker login -u $USER_DOCKER -p $PASS_DOCKER $SOURCE_DOCKER
docker pull $SOURCE_DOCKER/$IMAGE_NAME
docker run -d --name $CONTAINER_NAME -p $port_api:80 --restart=unless-stopped $SOURCE_DOCKER/$IMAGE_NAME

