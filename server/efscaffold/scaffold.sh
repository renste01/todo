#!/bin/bash
set -a
source .env
set +a

dotnet tool install -g dotnet-ef
dotnet ef dbcontext scaffold "Server=ep-delicate-art-b1fiwd0j-pooler.c-5.eu-central-1.aws.neon.tech;DB=neondb;UID=neondb_owner;PWD=npg_3adGL2spFWKf;SslMode=require" Npgsql.EntityFrameworkCore.PostgreSQL
  --output-dir ./Entities 
  --context-dir .
  --context MyDbContext
  --no-onconfiguring
  --namespace efscaffold.Entities
  --context-namespace Infrastructure.Postgres.Scaffolding
  --schema todosystem
  --force