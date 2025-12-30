FROM ubuntu:latest
WORKDIR /app

COPY package*.json ./
RUN npm install --production

COPY /app/dist ./dist
COPY /app/views ./views
COPY /app/public ./public

EXPOSE 3000
CMD ["npm", "run", "serve"]
