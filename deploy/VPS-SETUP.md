# VPS setup for Hostinger-style Ubuntu VPS with nginx

These steps assume:

- your existing Next.js app is already running behind nginx
- you want Leadz at `http://YOUR_VPS_IP/leadz/`
- nginx is serving the same IP already

## 1. Upload or clone this repository on the VPS

```bash
cd /var/www
sudo git clone https://github.com/iaaannelops/landing-page-leadz.git leadz-src
cd /var/www/leadz-src
```

## 2. Sync the static files into the public directory

```bash
chmod +x deploy/install-leadz-static.sh
./deploy/install-leadz-static.sh /var/www/leadz-src /var/www/leadz
```

## 3. Install the nginx location snippet

```bash
sudo mkdir -p /etc/nginx/snippets
sudo cp deploy/nginx-leadz-location.conf /etc/nginx/snippets/leadz-static.conf
```

## 4. Add the snippet to the existing server block

Find the active nginx site config first:

```bash
sudo nginx -T | less
```

Then edit the server block that already serves your VPS IP or your Next.js app and add:

```nginx
include /etc/nginx/snippets/leadz-static.conf;
```

## 5. Validate and reload nginx

```bash
sudo nginx -t
sudo systemctl reload nginx
```

## 6. Test

```bash
curl -I http://YOUR_VPS_IP/leadz/
curl -I http://YOUR_VPS_IP/leadz/logo-leadz.png
```

Expected result: `HTTP/1.1 200 OK`
