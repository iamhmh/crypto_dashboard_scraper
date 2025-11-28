COMPOSE = cd infra && docker compose
KAFKA_CONTAINER ?= kafka
BROKER ?= kafka:9092

up:        ## Démarre l'infra
	$(COMPOSE) up -d

down:      ## Stoppe l'infra
	$(COMPOSE) down

ps:        ## Statut des conteneurs
	$(COMPOSE) ps

logs:      ## Logs infra
	$(COMPOSE) logs -f --tail=200

topics:    ## Crée les topics requis
	bash scripts/create_topics.sh

topics-list: ## Liste les topics
	docker exec -it $(KAFKA_CONTAINER) kafka-topics --bootstrap-server $(BROKER) --list

kafka-ui:  ## Ouvre Kafka-UI
	open http://localhost:8080 || xdg-open http://localhost:8080

pgadmin:
	open http://localhost:5050 || xdg-open http://localhost:5050

help:
	@grep -E '^[a-zA-Z_-]+:.*?##' Makefile | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-14s\033[0m %s\n", $$1, $$2}'
