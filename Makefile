COMPOSE_FILE = srcs/docker-compose.yml
DATA_PATH = /home/moel-hal/data
MYSQL_PATH = $(DATA_PATH)/mysql
WORDPRESS_PATH = $(DATA_PATH)/wordpress
DOCKER_COMPOSE = docker compose

.PHONY: all build up down start stop restart clean fclean re logs ps help

all: build up

build:
	@mkdir -p $(MYSQL_PATH)
	@mkdir -p $(WORDPRESS_PATH)
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) build

up:
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) up -d

down:
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) down

start:
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) start

stop:
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) stop

restart: stop start

clean: down
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) down -v

fclean: clean
	@docker system prune -af --volumes
	@sudo rm -rf $(DATA_PATH)

re: fclean all

logs:
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) logs -f

ps:
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) ps

help:
	@echo "Inception - Makefile Help"
	@echo ""
	@echo "Available commands:"
	@echo "  make              - Build and start all containers"
	@echo "  make build        - Create directories and build images"
	@echo "  make up           - Start containers"
	@echo "  make down         - Stop and remove containers"
	@echo "  make start        - Start existing containers"
	@echo "  make stop         - Stop containers"
	@echo "  make restart      - Restart containers"
	@echo "  make clean        - Remove containers and Docker volumes"
	@echo "  make fclean       - Complete cleanup (containers + data)"
	@echo "  make re           - Rebuild everything from scratch"
	@echo "  make logs         - Display logs in real-time"
	@echo "  make ps           - Display container status"
	@echo "  make help         - Display this help"