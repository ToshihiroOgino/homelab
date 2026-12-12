.PHONY: install up down update reload vault-backup publish

install:
	./cron/install.sh

up:
	docker compose up -d

down:
	docker compose down

update: vault-backup
	docker compose pull --ignore-buildable
	docker compose build --pull
	docker compose up -d

reload:
	docker exec caddy caddy reload --config /etc/caddy/Caddyfile

vault-backup:
	./vaultwarden/backup.sh

publish:
	git ls-remote --exit-code public main >/dev/null 2>&1 && git fetch -q public main || true
	parent=$$(git rev-parse -q --verify refs/remotes/public/main); \
	git push public "$$(git commit-tree 'HEAD^{tree}' $${parent:+-p $$parent} -m update):refs/heads/main"
