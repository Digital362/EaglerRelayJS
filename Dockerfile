FROM node:20-alpine
WORKDIR /app
COPY . .
RUN npm install && npx tsc
WORKDIR /relay
EXPOSE 8080
CMD ["node", "/app/dist/index.js", "--port", "8080"]
