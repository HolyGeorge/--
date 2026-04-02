# Static site — Railway detects Dockerfile and skips Railpack auto-detect issues
FROM node:20-alpine

WORKDIR /app

COPY package.json ./
RUN npm install --omit=dev

COPY index.html ./

ENV NODE_ENV=production
EXPOSE 3000

# Railway sets PORT; serve must listen on 0.0.0.0
CMD ["sh", "-c", "exec ./node_modules/.bin/serve -s . -l tcp://0.0.0.0:${PORT:-3000}"]
