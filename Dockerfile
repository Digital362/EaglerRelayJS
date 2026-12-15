FROM node:20-alpine
WORKDIR /relay
COPY . /app
RUN npm install -g /app
EXPOSE 8080
CMD ["eaglerrelayjs", "--port", "8080"]
