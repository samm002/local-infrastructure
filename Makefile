create-local-network:
	docker network create dev_net 2>/dev/null || true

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
