#backend
FROM node:18 AS backend-dev
WORKDIR /app/backend
COPY backend/package*.json ./
RUN npm install --ignore-scripts=false
COPY backend/src ./src
EXPOSE 3000
CMD ["npm", "run", "dev"]

#client
FROM node:18 AS client-dev
WORKDIR /app/client
COPY client/package*.json ./
RUN npm install --ignore-scripts=false
COPY client/ .
EXPOSE 5173
RUN npm run build

#prod
FROM node:18 AS production
WORKDIR /app
COPY --from=backend-dev /app/backend ./backend
COPY --from=client-dev /app/client/dist ./backend/src/static
WORKDIR /app/backend
EXPOSE 3000
CMD ["node", "src/index.js"]
