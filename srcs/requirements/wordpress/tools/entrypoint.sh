#!/bin/bash
set -e

cd /var/www/html

# Attendre que MariaDB soit prêt
echo "⏳ Attente de MariaDB..."
until mysqladmin ping -h mariadb -u"${MYSQL_USER}" -p"${MYSQL_PASSWORD}" --silent; do
    echo "⏳ MariaDB n'est pas encore prêt..."
    sleep 2
done
echo "✅ MariaDB est prêt !"

# Configurer WordPress si ce n'est pas déjà fait
if [ ! -f wp-config.php ]; then
    echo "🔧 Configuration de WordPress..."
    
    # Créer wp-config.php avec WP-CLI
    wp config create \
        --dbname="${MYSQL_DATABASE}" \
        --dbuser="${MYSQL_USER}" \
        --dbpass="${MYSQL_PASSWORD}" \
        --dbhost=mariadb \
        --allow-root
    
    echo "✅ wp-config.php créé"
fi

# Installer WordPress si ce n'est pas déjà fait
if ! wp core is-installed --allow-root 2>/dev/null; then
    echo "🔧 Installation de WordPress..."
    
    wp core install \
        --url="${WP_URL}" \
        --title="${WP_TITLE}" \
        --admin_user="${WP_ADMIN_USER}" \
        --admin_password="${WP_ADMIN_PASSWORD}" \
        --admin_email="${WP_ADMIN_EMAIL}" \
        --allow-root
    
    echo "✅ WordPress installé"
    
    # Créer le deuxième utilisateur (non-admin)
    echo "🔧 Création de l'utilisateur normal..."
    wp user create \
        "${WP_USER}" \
        "${WP_USER_EMAIL}" \
        --user_pass="${WP_USER_PASSWORD}" \
        --role=author \
        --allow-root
    
    echo "✅ Utilisateur ${WP_USER} créé"
fi

# Corriger les permissions
chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html

echo "🚀 Démarrage de PHP-FPM..."
exec "$@"