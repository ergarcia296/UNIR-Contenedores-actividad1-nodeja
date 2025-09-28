# Usa una imagen oficial de Node.js como base
FROM node:lts-alpine 

# Establece el directorio de trabajo dentro del contenedor
WORKDIR /app 

# Copia los archivos de tu aplicación al directorio de trabajo
COPY package*.json ./

# Instala las dependencias de la aplicación
RUN npm install 

# Copia el resto del código fuente de la aplicación
COPY . . 

# Expón el puerto en el que escuchará la aplicación
EXPOSE 3000 

# Define el comando para iniciar la aplicación
CMD [ "npm", "start" ] 

