FROM node:20-slim

RUN npm install -g serve

WORKDIR /app

COPY package.json ./
RUN npm install --production=false

COPY . .

EXPOSE 80

CMD ["serve", ".", "-l", "80"]
