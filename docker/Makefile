init:
	[ -d data/synapse ] || git clone https://github.com/matrix-org/synapse.git data/synapse
	make up
	make composer_install
	docker compose exec app-php php artisan storage:link --relative
	docker compose exec app-php php artisan key:generate --force
	docker compose exec app-php php artisan jwt:secret --always-no
	make migrate
	make seed
	docker compose exec app-php php artisan cache:clear
	docker compose exec app-php php artisan route:cache
up:
	export DOCKER_BUILDKIT=1
	export COMPOSE_DOCKER_CLI_BUILD=1
	docker compose up -d
composer_install:
	docker compose run --rm app-php composer install
migrate:
	docker compose run --rm app-php php artisan migrate --force
seed:
	docker compose run --rm app-php php artisan db:seed --force
	docker compose run --rm app-php php artisan db:seed --class=AdminUserSeeder --force
recreate-php:
	docker compose up -d --force-recreate --no-deps --build app-php
recreate-js:
	docker compose up -d app-node
recreate-pg:
	docker compose up -d --force-recreate --no-deps --build app-postgres
recreate-synapse:
	docker compose up -d --force-recreate --no-deps --build app-synapse
recreate-asterisk:
	docker compose up -d --force-recreate --no-deps --build app-asterisk
recreate-nginx:
	docker compose up -d --force-recreate --no-deps --build app-nginx
restart-asterisk:
	docker compose run --rm app-asterisk asterisk -rx "core restart now"
gophp:
	docker compose exec app-php bash
docker-down-clear:
	docker compose down -v --remove-orphans
tests:
	docker compose run app-php php artisan test
swagger-gen:
	docker compose exec app-php php artisan l5-swagger:generate
