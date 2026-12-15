FROM node:20-alpine
WORKDIR /app
COPY . .
RUN npm install && npx tsc
WORKDIR /relay
EXPOSE 8080
CMD ["node", "/app/dist/cli.js", "--port", "8080"]
