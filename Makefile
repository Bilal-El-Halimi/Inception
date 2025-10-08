# Variables
COMPOSE_FILE = srcs/docker-compose.yml
DATA_PATH = /home/moel-hal/data
MYSQL_PATH = $(DATA_PATH)/mysql
WORDPRESS_PATH = $(DATA_PATH)/wordpress
DOCKER_COMPOSE = docker compose

# Couleurs
GREEN = \033[0;32m
YELLOW = \033[0;33m
RED = \033[0;31m
NC = \033[0m

.PHONY: all build up down start stop restart clean fclean re logs ps help

all: build up

build:
	@echo "$(YELLOW)📁 Création des dossiers de données...$(NC)"
	@mkdir -p $(MYSQL_PATH)
	@mkdir -p $(WORDPRESS_PATH)
	@echo "$(GREEN)✅ Dossiers créés$(NC)"
	@echo "$(YELLOW)🔨 Build des images Docker...$(NC)"
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) build
	@echo "$(GREEN)✅ Build terminé$(NC)"

up:
	@echo "$(YELLOW)🚀 Démarrage des containers...$(NC)"
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) up -d
	@echo "$(GREEN)✅ Containers démarrés$(NC)"
	@echo "$(GREEN)🌐 Accédez à votre site sur https://moel-hal.42.fr$(NC)"

down:
	@echo "$(YELLOW)🛑 Arrêt des containers...$(NC)"
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) down
	@echo "$(GREEN)✅ Containers arrêtés$(NC)"

start:
	@echo "$(YELLOW)▶️  Démarrage des containers...$(NC)"
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) start
	@echo "$(GREEN)✅ Containers démarrés$(NC)"

stop:
	@echo "$(YELLOW)⏸️  Arrêt des containers...$(NC)"
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) stop
	@echo "$(GREEN)✅ Containers arrêtés$(NC)"

restart: stop start

clean: down
	@echo "$(YELLOW)🧹 Nettoyage des volumes Docker...$(NC)"
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) down -v
	@echo "$(GREEN)✅ Volumes Docker supprimés$(NC)"

fclean: clean
	@echo "$(RED)🗑️  Suppression complète...$(NC)"
	@docker system prune -af --volumes
	@sudo rm -rf $(DATA_PATH)
	@echo "$(GREEN)✅ Nettoyage complet terminé$(NC)"

re: fclean all

logs:
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) logs -f

ps:
	@$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) ps

help:
	@echo "$(GREEN)Inception - Makefile Help$(NC)"
	@echo ""
	@echo "$(YELLOW)Commandes disponibles :$(NC)"
	@echo "  make              - Build et démarrer tous les containers"
	@echo "  make build        - Créer les dossiers et build les images"
	@echo "  make up           - Démarrer les containers"
	@echo "  make down         - Arrêter et supprimer les containers"
	@echo "  make start        - Démarrer les containers existants"
	@echo "  make stop         - Arrêter les containers"
	@echo "  make restart      - Redémarrer les containers"
	@echo "  make clean        - Supprimer containers et volumes Docker"
	@echo "  make fclean       - Nettoyage complet (containers + données)"
	@echo "  make re           - Reconstruire tout depuis zéro"
	@echo "  make logs         - Afficher les logs en temps réel"
	@echo "  make ps           - Afficher le status des containers"
	@echo "  make help         - Afficher cette aide"
