FROM node:20-alpine
WORKDIR /app
COPY . .
RUN npm install && npm install -g tsx
WORKDIR /relay
EXPOSE 8080
CMD ["tsx", "/app/src/index.ts", "--port", "8080"]
