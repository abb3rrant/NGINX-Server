# NGINX Docker Container with Automatic Let's Encrypt SSL

This Docker setup provides an NGINX reverse proxy with automatic SSL certificate management using Let's Encrypt and Certbot.

## Features

- 🚀 Fast container startup
- 🔒 Automatic SSL certificate generation and renewal
- 🔄 HTTP to HTTPS redirects
- 📦 Docker Compose for easy management
- 🛡️ Security headers included
- 📊 Gzip compression enabled

## Prerequisites

- Docker and Docker Compose installed
- A registered domain name pointing to your server
- Ports 80 and 443 open and accessible from the internet

## Quick Start

1. **Clone or download this repository**

2. **Configure your domain and email**

   Edit `docker-compose.yml` and replace:
   - `yourdomain.com` with your actual domain
   - `your-email@example.com` with your email address

3. **Build and run the containers**

   ```bash
   docker-compose up -d --build
   ```

4. **Check the logs**

   ```bash
   docker-compose logs -f nginx
   ```

   You should see Certbot obtaining certificates and NGINX starting with SSL.

## Configuration

### Environment Variables

- `DOMAIN`: Your domain name (required for SSL)
- `EMAIL`: Your email address for Let's Encrypt notifications (required for SSL)

### Volumes

- `certbot-webroot`: Stores ACME challenge files
- `certbot-certs`: Stores SSL certificates

### Ports

- `80`: HTTP (redirects to HTTPS)
- `443`: HTTPS

## File Structure

```
.
├── Dockerfile              # NGINX container with Certbot
├── docker-compose.yml      # Multi-service setup
├── nginx.conf             # NGINX configuration
├── entrypoint.sh          # Startup script
├── html/                  # Static content (example)
│   └── index.html
└── README.md              # This file
```

## How It Works

1. **First Run**: The entrypoint script checks if SSL certificates exist for your domain
2. **Certificate Generation**: If no certificates are found, Certbot obtains them using HTTP-01 challenge
3. **NGINX Configuration**: NGINX starts with SSL enabled if certificates are available
4. **Automatic Renewal**: The `certbot` service runs every 12 hours to renew certificates before expiration

## Testing

### Without SSL (for development)

If you don't set `DOMAIN` and `EMAIL` environment variables, NGINX will run without SSL on port 80.

### With SSL

1. Ensure your domain DNS points to your server
2. Set the environment variables in `docker-compose.yml`
3. Run `docker-compose up -d --build`
4. Visit `https://yourdomain.com` - you should see a valid SSL certificate

## Troubleshooting

### Certificate Issues

- Check that ports 80 and 443 are open
- Verify your domain DNS is pointing to the correct IP
- Check logs: `docker-compose logs certbot`

### NGINX Errors

- View logs: `docker-compose logs nginx`
- Test configuration: `docker-compose exec nginx nginx -t`

### Renewal Problems

- Certificates renew automatically every 12 hours
- Manual renewal: `docker-compose exec certbot certbot renew`
- Force renewal: `docker-compose exec certbot certbot certonly --force-renewal -d yourdomain.com`

## Security Notes

- SSL certificates are stored in Docker volumes
- Back up the `certbot-certs` volume regularly
- The setup includes security headers (HSTS, XSS protection, etc.)
- Rate limiting is configured to prevent abuse

## Customization

### Adding Your App

Replace the example `app` service in `docker-compose.yml` with your actual application:

```yaml
app:
  image: your-app-image
  ports:
    - "3000:3000"
```

Update the `upstream` in `nginx.conf` accordingly.

### Custom NGINX Config

Modify `nginx.conf` for:
- Additional server blocks
- Custom proxy settings
- Static file serving
- Rate limiting rules

## License

This setup is provided as-is for educational and development purposes.