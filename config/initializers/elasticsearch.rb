Elasticsearch::Model.client = Elasticsearch::Client.new(
  url: ENV.fetch('ELASTICSEARCH_HOST', 'http://elasticsearch:9200'),
  log: true
)
