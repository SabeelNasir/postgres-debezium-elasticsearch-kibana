


# ElasticSearch & Kibana
 ### How to Setup Authentication Password for Elasticsearch services & Kibana
    * set envrionment envs of elasticsearch service
        environment:
        - xpack.security.enabled=true
        - xpack.security.http.ssl.enabled=false
        - xpack.security.transport.ssl.enabled=false
    * docker-compose down
    * docker-compose up -d
    * Setup Password
        docker exec -it elasticsearch /usr/share/elasticsearch/bin/elasticsearch-setup-passwords interactive
    * Reset Password of SPecific Username
        docker exec -it elasticsearch /usr/share/elasticsearch/bin/elasticsearch-reset-password -u kibana_system
    * Set envs of kibana service as well
        environment:
            ELASTICSEARCH_USERNAME: kibana_system
            ELASTICSEARCH_PASSWORD: <Password>
            xpack.security.enabled: true
    * Superadmin for Kibana Dashboard
        - user: elastic