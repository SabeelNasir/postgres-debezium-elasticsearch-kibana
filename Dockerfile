# Dockerfile
FROM debezium/connect:2.6

# Download and install Confluent Elasticsearch sink connector
RUN curl -sSL https://api.hub.confluent.io/api/plugins/confluentinc/kafka-connect-elasticsearch/versions/14.0.9/archive \
    -o /tmp/es.zip && \
    mkdir -p /kafka/connectors/elasticsearch && \
    unzip /tmp/es.zip -d /kafka/connectors/elasticsearch && \
    rm -rf /tmp/es.zip
