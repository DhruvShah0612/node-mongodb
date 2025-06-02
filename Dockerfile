FROM public.ecr.aws/docker/library/node:20-alpine

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

RUN npm install pm2 -g

RUN apk add --no-cache nginx

EXPOSE 8000

COPY nginx.conf /etc/nginx/nginx.conf

CMD /bin/sh -c "pm2 start index.js --no-daemon && nginx -g 'daemon off;'"
