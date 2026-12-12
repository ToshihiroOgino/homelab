PUBLIC_URL = https://github.com/ToshihiroOgino/homelab.git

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
	git fetch -q $(PUBLIC_URL) main
	msg=$$(mktemp) && trap 'rm -f "$$msg"' EXIT && $$(git var GIT_EDITOR) "$$msg" && test -s "$$msg" && \
		git push $(PUBLIC_URL) "$$(git commit-tree 'HEAD^{tree}' -p FETCH_HEAD -F "$$msg"):refs/heads/main"
