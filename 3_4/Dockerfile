FROM docker

WORKDIR /app

COPY builder.sh /usr/local/bin

ENV DOCKER_USER=""

ENV DOCKER_PWD=""

RUN chmod +x /usr/local/bin/builder.sh

ENTRYPOINT ["builder.sh"]
