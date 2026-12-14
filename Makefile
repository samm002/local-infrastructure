create-local-network:
	docker network create dev_net 2>/dev/null || true

up-postgres:
	docker compose -f ./postgresql/docker-compose.yaml up -d --build

down-postgres:
	docker compose -f ./postgresql/docker-compose.yml down

exec-postgres:
	docker exec -it postgres psql -U postgres

up-mongodb:
	docker compose -f ./mongodb/docker-compose.yml up -d --build

down-mongodb:
	docker compose -f ./mongodb/docker-compose.yml down

up-minio:
	docker compose -f ./minio/docker-compose.yml up -d --build
	
down-minio:
	docker compose -f ./minio/docker-compose.yml down

up-redis:
	docker compose -f ./redis/docker-compose.yml up -d --build

down-redis:
	docker compose -f ./redis/docker-compose.yml down
