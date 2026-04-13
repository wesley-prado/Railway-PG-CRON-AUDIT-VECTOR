FROM ghcr.io/railwayapp-templates/postgres-ssl:17.9

RUN apt-get update \
    && apt-get install -y \
        postgresql-17-cron \
        postgresql-17-pgaudit \
        postgresql-17-pgvector \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

CMD ["postgres", "-c", "shared_preload_libraries=pg_cron,pgaudit", "-c", "cron.database_name=railway", "-c", "pgaudit.log=ddl, role"]
