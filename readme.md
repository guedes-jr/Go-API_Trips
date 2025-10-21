# Go API Trips

API REST para gerenciamento de viagens.

Resumo
- Serviço Postgres em Docker: `compose.yml`
- Código Go: `cmd/trips`
- Migrações: `internal/pgstore/migrations/`
- Configuração do tern: `internal/pgstore/migrations/tern.conf`
- SQLC config: `internal/pgstore/sqlc.yaml`
- OpenAPI spec: `internal/api/spec/trips.spec.json`

Requisitos
- Go 1.18+
- Docker & Docker Compose
- (Opcional) tern, sqlc

Quickstart (Docker)
```bash
docker compose -f compose.yml up -d
docker compose -f compose.yml ps
```

Conectar ao banco (host)
- Se executar tern/localmente e o Postgres expõe a porta: use 127.0.0.1
```bash
psql -h 127.0.0.1 -U postgres -d trips_db
```
- Se preferir rodar migrations dentro da network Docker, use o nome do serviço (`db`) no config do tern.

Rodar migrações (tern)
```bash
# caso haja problema de resolução DNS do binário Go:
GODEBUG=netdns=cgo tern migrate --migrations ./internal/pgstore/migrations --config ./internal/pgstore/migrations/tern.conf

# ou, normalmente:
tern migrate --migrations ./internal/pgstore/migrations --config ./internal/pgstore/migrations/tern.conf
```

Executar a API
```bash
# executar diretamente
go run ./cmd/trips

# ou build
go build -o bin/trips ./cmd/trips
./bin/trips
```

Gerar queries (sqlc)
```bash
sqlc generate --file internal/pgstore/sqlc.yaml
```

Boas práticas
- Não commitar credenciais. Use variáveis de ambiente ou um arquivo de configuração ignorado.
- Mantenha migrações e o schema sincronizados.

Licença
- Adicione a licença desejada (ex.: MIT).