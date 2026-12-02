FROM node:lts

WORKDIR /app

ENV NODE_ENV=development

# Recent node:lts images no longer bundle yarn, so install the classic
# CLI that matches the repo's yarn.lock (v1) before running the app.
RUN npm install -g yarn

CMD yarn && yarn dev
