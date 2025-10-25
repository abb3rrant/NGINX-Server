#!/bin/sh

# Function to check if certificate exists
check_cert() {
    if [ -f "/etc/letsencrypt/live/$DOMAIN/fullchain.pem" ]; then
        echo "Certificate exists for $DOMAIN"
        return 0
    else
        echo "Certificate not found for $DOMAIN"
        return 1
    fi
}

# Function to obtain certificate
obtain_cert() {
    echo "Obtaining certificate for $DOMAIN..."
    certbot certonly --webroot -w /var/www/certbot -d $DOMAIN --email $EMAIL --agree-tos --non-interactive
    if [ $? -eq 0 ]; then
        echo "Certificate obtained successfully"
        return 0
    else
        echo "Failed to obtain certificate"
        return 1
    fi
}

# Main logic
if [ -z "$DOMAIN" ]; then
    echo "DOMAIN environment variable not set. Starting NGINX without SSL."
    nginx -g 'daemon off;'
    exit 0
fi

if [ -z "$EMAIL" ]; then
    echo "EMAIL environment variable not set. Starting NGINX without SSL."
    nginx -g 'daemon off;'
    exit 0
fi

# Check if certificate exists
if check_cert; then
    echo "Using existing certificate"
else
    # Try to obtain certificate
    if obtain_cert; then
        echo "Certificate obtained"
    else
        echo "Failed to obtain certificate. Starting NGINX without SSL."
    fi
fi

# Start NGINX
echo "Starting NGINX..."
nginx -g 'daemon off;'