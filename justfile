# Carrega automaticamente as variáveis do arquivo .env
set dotenv-load

# Diretório padrão para salvar os backups e nome do container
BACKUP_DIR := "backups"
CONTAINER_NAME := "mysql-local"

# Faz o backup completo (Estrutura + Dados)
backup:
    @mkdir -p {{BACKUP_DIR}}
    @echo "Iniciando backup completo do banco $DATABASE_NAME..."
    @docker exec -i {{CONTAINER_NAME}} mysqldump -u$DATABASE_USER -p$DATABASE_PASSWORD $DATABASE_NAME > {{BACKUP_DIR}}/backup_full_$(date +%Y%m%d_%H%M%S).sql
    @echo "Backup completo concluído com sucesso em {{BACKUP_DIR}}/"

# Faz o backup apenas do schema (Estrutura das tabelas, sem dados)
backup-schema:
    @mkdir -p {{BACKUP_DIR}}
    @echo "Iniciando backup apenas do schema do banco $DATABASE_NAME..."
    @docker exec -i {{CONTAINER_NAME}} mysqldump --no-data $DATABASE_NAME > {{BACKUP_DIR}}/backup_schema_$(date +%Y%m%d_%H%M%S).sql
    @echo "Backup do schema concluído com sucesso em {{BACKUP_DIR}}/"

# Restaura um backup (Uso: just restore backups/arquivo.sql)
restore file="":
    @if [ "{{file}}" = "" ]; then \
        echo "Erro: Informe o arquivo de backup."; \
        echo "Exemplo: just restore backups/backup_full_20260604_120000.sql"; \
        exit 1; \
    fi
    @echo "ATENCAO: Voce esta prestes a sobrescrever o banco $DATABASE_NAME com o arquivo {{file}}."
    @echo "Restaurando..."
    @docker exec -i {{CONTAINER_NAME}} mysql -u$DATABASE_USER -p$DATABASE_PASSWORD $DATABASE_NAME < {{file}}
    @echo "Restauracao concluida com sucesso!"