PUBLIC_URL = https://github.com/ToshihiroOgino/homelab.git
TOFU = mise -C terraform exec -- tofu

.PHONY: install up down update reload backup auto-backup tofu-init tofu-plan tofu-apply publish

install:
	mise install

up:
	docker compose up -d

down:
	docker compose down

update: backup
	docker compose pull --ignore-buildable
	docker compose build --pull
	docker compose up -d

reload:
	docker exec caddy caddy reload --config /etc/caddy/Caddyfile

backup:
	./vaultwarden/backup/backup.sh

auto-backup:
	./vaultwarden/backup/systemd/install.sh

tofu-init:
	$(TOFU) init

tofu-plan:
	$(TOFU) plan

tofu-apply:
	$(TOFU) apply
	mkdir -p cloudflared
	token=$$($(TOFU) output -raw tunnel_token) && \
		(umask 077 && echo "TUNNEL_TOKEN=$$token" > cloudflared/.env)

publish:
	git fetch -q $(PUBLIC_URL) main
	msg=$$(mktemp) && trap 'rm -f "$$msg"' EXIT && $$(git var GIT_EDITOR) "$$msg" && test -s "$$msg" && \
		git push $(PUBLIC_URL) "$$(git commit-tree 'HEAD^{tree}' -p FETCH_HEAD -F "$$msg"):refs/heads/main"
