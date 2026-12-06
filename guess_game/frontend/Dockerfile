ARG NODE_VERSION=18
ARG NGINX_VERSION=1.28

FROM node:${NODE_VERSION}-bookworm-slim AS build
WORKDIR /app

# Instalar as dependências do lockfile e omitir o binário de testes do Cypress.
COPY package.json package-lock.json ./
RUN CYPRESS_INSTALL_BINARY=0 npm ci --legacy-peer-deps

# Compilar o React com um endereço relativo para usar a mesma origem do NGINX.
COPY public/ public/
COPY src/ src/
COPY tsconfig.json ./
ENV REACT_APP_BACKEND_URL=/api
RUN npm run build

FROM nginx:${NGINX_VERSION}-alpine
# Copiar os arquivos estáticos para a imagem que atende às requisições.
COPY --from=build /app/build/ /usr/share/nginx/html/
COPY nginx.conf /etc/nginx/conf.d/default.conf
