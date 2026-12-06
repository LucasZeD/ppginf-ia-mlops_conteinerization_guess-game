# Guess Game com Docker Compose

Prática de conteinerização do [Guess Game](https://github.com/fams/guess_game). Após iniciar os serviços, abrir **http://localhost:8080**.

## Instalação e execução

Instalar o Docker Desktop com contêineres Linux no Windows ou macOS. No Linux, instalar o Docker Engine e o plugin Docker Compose. Confirmar a instalação com `docker version` e `docker compose version`.

```sh
git clone https://github.com/LucasZeD/ppginf-ia-mlops_conteinerization_guess-game.git
cd ppginf-ia-mlops_conteinerization_guess-game
docker compose up -d --build --wait
docker compose ps
```

Para personalizar a porta ou as credenciais antes da primeira execução, copiar `.env.example` para `.env` na raiz. No PowerShell, usar `Copy-Item .env.example .env`. No Linux ou macOS, usar `cp .env.example .env`. Os valores padrão permitem executar a prática local sem criar esse arquivo.

## Serviços e redes

- **Frontend.** Compilar o React com Node 18 em uma etapa do Dockerfile e copiar o resultado para o NGINX. Encaminhar `/api/` ao Flask na mesma origem do frontend. Usar `index.html` como fallback para a navegação direta nas rotas do React.
- **Backend.** Executar duas réplicas do Flask com Python 3.12. Distribuir as requisições em rodízio (*round robin*) pelo NGINX. Consultar o DNS interno do Docker para atualizar os endereços das réplicas após recriações. Usar a rede `web` para alcançar o Flask e a rede interna `dados` para acessar o PostgreSQL.
- **PostgreSQL.** Manter os jogos no volume nomeado `postgres_data`. Inicializar a tabela no primeiro uso do volume, antes da conexão simultânea das réplicas. Manter a porta do banco acessível pela rede interna. As réplicas consultam a mesma tabela, portanto uma instância pode criar um jogo e outra pode receber a tentativa.
- **Reinício.** Aplicar `unless-stopped` aos três serviços para reiniciar contêineres após a saída do processo, salvo parada manual. Usar as verificações de saúde para ordenar a subida. Em caso de perda das conexões após uma queda do Postgres, aguardar o banco ficar saudável e executar `docker compose restart backend`, pois o código original mantém uma conexão por processo.

## Verificação

1. Abrir a página inicial, criar um jogo com uma palavra e guardar o ID. Usar a tela de adivinhação para testar uma tentativa incorreta e depois informar a palavra original.
2. Consultar a saúde várias vezes para observar a alternância dos endereços no cabeçalho `X-Upstream-Addr`. Repetir o comando abaixo e conferir também o status HTTP 200. No Windows, usar `curl.exe`.
3. Reduzir o backend a uma réplica com `docker compose up -d --no-deps --scale backend=1 --wait backend`. Repetir a consulta e testar o jogo pela interface. Restaurar as duas réplicas com `docker compose up -d --no-deps --wait backend`.
4. Para simular uma saída inesperada do Flask, com a pilha estável, executar o comando abaixo. Conferir a recuperação com `docker compose ps` e repetir a consulta.
5. Executar `docker compose down` e `docker compose up -d --wait`. Testar novamente o ID do primeiro jogo para confirmar a persistência. Preservar o volume evitando `docker compose down -v`, que o remove.

```sh
curl -i http://localhost:8080/api/health
docker compose exec --index 1 backend python -c "import os; from pathlib import Path; os.kill(int(Path('/proc/1/task/1/children').read_text().split()[0]), 9)"
```

Para investigar a inicialização, consultar `docker compose logs --tail 50`.

## Atualização de imagens

Editar as tags em `.env` e recriar o serviço correspondente. As imagens do backend e do frontend são construídas localmente. O Compose usa `BACKEND_VERSION` e `FRONTEND_VERSION` para identificá-las e os argumentos de build para selecionar as imagens base.

- **Backend.** Atualizar `BACKEND_VERSION` ao preparar uma nova imagem a partir do código desejado. Manter Python na linha 3.12 e ajustar `PYTHON_VERSION` para selecionar outra tag dessa linha. Executar `docker compose build --pull backend` e `docker compose up -d --no-deps --wait backend`.
- **Frontend.** Atualizar `FRONTEND_VERSION` e, quando aplicável, `NGINX_VERSION` ou `NODE_VERSION`, mantendo Node 18 e NGINX 1.27.3 ou posterior para a resolução dinâmica do upstream. Executar `docker compose build --pull frontend` e `docker compose up -d --no-deps --wait frontend`.
- **PostgreSQL.** Para uma atualização dentro da versão principal 16, ajustar `POSTGRES_VERSION`, executar `docker compose pull db` e depois `docker compose up -d --wait`. A dependência do backend foi configurada para reiniciá-lo na atualização gerenciada pelo Compose. Para trocar a versão principal, realizar backup e migração do cluster com `pg_dump` e restauração ou `pg_upgrade` antes de substituir a imagem.

As variáveis `POSTGRES_DB`, `POSTGRES_USER` e `POSTGRES_PASSWORD` são usadas na inicialização de um volume novo. Em um volume existente, alterar os usuários ou senhas no próprio PostgreSQL e atualizar a configuração do backend em conjunto.
