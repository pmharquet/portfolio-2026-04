FROM node:22.24-alpine

# npm embarqué dans l'image : met à jour cross-spawn, tar, etc. (correctifs de sécurité)
RUN npm install -g npm@latest

WORKDIR /app

COPY package*.json ./
RUN npm install --legacy-peer-deps

COPY . .

RUN chmod -R +x node_modules/.bin

EXPOSE 5173

CMD ["npm", "run", "dev", "--", "--host"]
