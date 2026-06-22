FROM node:22-alpine
RUN apk add --no-cache git ca-certificates && npm install -g opencode-ai@latest && npm cache clean --force
WORKDIR /app
COPY server.js .
ENV PORT=10010 API_KEY=sk-opencode2api HOST=0.0.0.0
EXPOSE 10010
CMD ["node", "server.js"]
