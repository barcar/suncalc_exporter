FROM node:22.16.0

WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY index.js ./

USER node
EXPOSE 3418
ENV SUNCALC_PORT=3418

ENTRYPOINT ["sh", "-c", "exec node index.js --latitude \"$SUNCALC_LATITUDE\" --longitude \"$SUNCALC_LONGITUDE\" --listen-port \"$SUNCALC_PORT\""]
