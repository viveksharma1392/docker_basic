IMAGE_NAME=mssql-custom
CONTAINER_NAME=mssql
PORT=1433

include .env
export

.PHONY: build run stop rm logs exec restart

build:
	docker build -t $(IMAGE_NAME) .

run:
	docker run -d \
		--name $(CONTAINER_NAME) \
		-p $(PORT):1433 \
		-e ACCEPT_EULA=Y \
		-e SA_PASSWORD="$(SA_PASSWORD)" \
		$(IMAGE_NAME)

stop:
	docker stop $(CONTAINER_NAME)

rm:
	docker rm $(CONTAINER_NAME)

restart: stop rm run

logs:
	docker logs -f $(CONTAINER_NAME)

exec:
	docker exec -it $(CONTAINER_NAME) /opt/mssql-tools/bin/sqlcmd \
		-S localhost -U SA -P "$(SA_PASSWORD)"
