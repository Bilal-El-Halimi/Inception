#!/bin/bash
set -e

# Initialiser MySQL si nécessaire
if [ ! -d "/var/lib/mysql/mysql" ]; then
    echo "🔧 Initialisation de MariaDB..."
    mysql_install_db --user=mysql --datadir=/var/lib/mysql
fi

# Démarrer MariaDB temporairement pour la configuration
echo "🔧 Configuration de la base de données..."
mysqld --user=mysql --bootstrap --datadir=/var/lib/mysql << EOF
USE mysql;
FLUSH PRIVILEGES;
CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;
CREATE USER IF NOT EXISTS '${MYSQL_USER}'@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO '${MYSQL_USER}'@'%';
FLUSH PRIVILEGES;
EOF

echo "✅ Configuration terminée"
echo "🚀 Démarrage de MariaDB..."

# Démarrer MariaDB en mode normal
exec "$@"