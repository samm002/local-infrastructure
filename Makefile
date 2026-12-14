create-local-network:
	network="$${DEV_NETWORK_NAME:-dev_net}"; \
	docker network inspect -- "$$network" >/dev/null 2>&1 || docker network create -- "$$network"

up-postgres:
	cd postgresql && docker compose up -d --build

down-postgres:
	cd postgresql && docker compose down

exec-postgres:
	cd postgresql && docker compose exec postgres sh -c 'exec psql -U "$$POSTGRES_USER" -d "$$POSTGRES_DB"'

up-mongodb:
	cd mongodb && docker compose up -d --build

down-mongodb:
	cd mongodb && docker compose down

up-minio:
	cd minio && docker compose up -d --build
	
down-minio:
	cd minio && docker compose down

up-redis:
	cd redis && docker compose up -d --build

down-redis:
	cd redis && docker compose down

up-mqtt:
	cd mqtt && docker compose up -d --build

down-mqtt:
	cd mqtt && docker compose down