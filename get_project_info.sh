#!/bin/sh

cd "$1"

# verifica que existe el projecto
projectFile=$(ls *.csproj 2>/dev/null | head -n 1)
if [ -z "$projectFile" ]; then
    echo "No se encuentra el fichero csproj."
    exit 1 
fi
 
# obtiene el nombre del projecto
# projectName=$(grep -oP '<PackageId>\K[^<]+' "$projectFile")
projectName=$(grep '<PackageId>' "$projectFile" | sed -n 's/.*<PackageId>\([^<]*\)<\/PackageId>.*/\1/p')
if [ -z "$projectName" ]; then
    echo "No se ha configurado el nombre del projecto."
    exit 1 
fi
 
# Obtiene la version del projecto
# projectVersion=$(grep -oP '<Version>\K[^<]+' "$projectFile")
projectVersion=$(grep '<Version>' "$projectFile" | sed -n 's/.*<Version>\([^<]*\)<\/Version>.*/\1/p')
if [ -z "$projectVersion" ]; then
    echo "No se ha configurado la versión del projecto."
    exit 1
fi

# Convierte CapitalLetter a minusculas separadas por guion
# lowercase=$(echo "$projectName" | sed 's/[A-Z]/ \L&/g')
# firstspace=$(echo "$lowercase" | sed 's/^ //')
# projectNameFormatted=$(echo "$firstspace" | sed 's/ /-/g')
projectNameFormatted=$(echo "$projectName" | tr '[:upper:]' '[:lower:]')

# prepara las variables para el eval
echo "IMAGE_NAME=$projectNameFormatted:$projectVersion"
echo "CONTAINER_NAME=$projectNameFormatted"
echo "ASSEMBLY_NAME=$projectName.dll"
 

 
# Text en consola
 
# PROJECT_INFO=$(./get_project_info.sh) && \
#     eval $PROJECT_INFO && \
#     echo $IMAGE_NAME && \
#     echo $CONTAINER_NAME && \
#     echo $ASSEMBLY_NAME 
