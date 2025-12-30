# ---------- Build stage ----------
FROM node:18-alpine AS build

WORKDIR /app

COPY package*.json tsconfig.json ./
RUN npm install

COPY src ./src
COPY views ./views
COPY public ./public
COPY data ./data

RUN npm run build

# ---------- Production stage ----------
FROM node:18-alpine

WORKDIR /app

COPY package*.json ./
RUN npm install --production


COPY --from=build /app/dist ./dist
COPY --from=build /app/views ./views
COPY --from=build /app/public ./public
COPY --from=build /app/data ./data

EXPOSE 3000
CMD ["npm", "run", "serve"]