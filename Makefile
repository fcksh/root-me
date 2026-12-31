.PHONY: build run stop clean shell

build:
	docker compose build

run:
	docker compose run --rm root-me

shell:
	docker compose run --rm root-me

stop:
	docker compose down

clean:
	docker compose down --rmi local --volumes