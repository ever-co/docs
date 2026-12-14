FROM node:26.15.0-alpine3.25

# node:26 images no longer bundle Yarn. Install Yarn classic (matches yarn.lock).
RUN npm install yarn@1.22.22 -g --force

WORKDIR /app/website

EXPOSE 3000 35729
COPY ./docs /app/docs
COPY ./website /app/website
RUN yarn install

CMD ["yarn", "start"]
