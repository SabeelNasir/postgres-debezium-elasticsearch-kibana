#!/bin/bash

# Register Debezium PostgreSQL Source Connector
curl -i -X POST http://localhost:8083/connectors/ -H "Content-Type: application/json" -d '{
  "name": "postgres-source-connector",
  "config": {
    "connector.class": "io.debezium.connector.postgresql.PostgresConnector",
    "tasks.max": "1",
    "database.hostname": "postgres",
    "database.port": "5432",
    "database.user": "postgres",
    "database.password": "postgres",
    "database.dbname": "sampledb",
    "database.server.name": "pgserver1",
    "plugin.name": "pgoutput",
    "slot.name": "debezium_slot",
    "publication.autocreate.mode": "filtered",
    "tombstones.on.delete": "false",
    "topic.prefix": "postgres",
    "schema.include.list": "public",
    "table.include.list": "public.customers,public.orders"
  }
}'

sleep 2

# Register Elasticsearch Sink Connector
curl -i -X POST http://localhost:8083/connectors/ -H "Content-Type: application/json" -d '{
  "name": "elasticsearch-sink-connector",
  "config": {
    "connector.class": "io.confluent.connect.elasticsearch.ElasticsearchSinkConnector",
    "tasks.max": "1",
    "topics": "postgres.public.customers,postgres.public.orders",
    "connection.url": "http://elasticsearch:9200",
    "type.name": "_doc",
    "key.ignore": "true",
    "schema.ignore": "true",
    "behavior.on.null.values": "delete"
  }
}'
