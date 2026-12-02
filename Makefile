UID=$(shell id -u)
GID=$(shell id -g)
DOCKER_PHP_SERVICE_8=php8

start: erase build composer-install bash

erase:
		docker compose down -v

build:
		docker compose build

composer-install:
		docker compose run --rm -u ${UID}:${GID} ${DOCKER_PHP_SERVICE_8} composer install --no-interaction

bash:
		docker compose run --rm -u ${UID}:${GID} ${DOCKER_PHP_SERVICE_8} sh

logs:
		docker compose logs -f ${DOCKER_PHP_SERVICE_8}

grumphp:
		docker compose run --rm -u ${UID}:${GID} ${DOCKER_PHP_SERVICE_8} vendor/bin/grumphp run
