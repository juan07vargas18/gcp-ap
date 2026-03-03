#las imagenes slim contiene solo el conjunto minimo de paquetes para ejecutar Node.js
FROM node:20-slim 

# WORKDIR /usr/src/app
WORKDIR /usr/src/app

# Copia archivos de dependencias
COPY package*.json ./

# Instalamos solo lo necesario para producción
#RUN ejecuta el comando espcificado
#Indica a npm que no instale devDependencies
RUN npm install --only=production

# Copia el resto del código
COPY . .

# Exponemos el puerto y ejecutamos
EXPOSE 8080
CMD [ "node", "index.js" ]