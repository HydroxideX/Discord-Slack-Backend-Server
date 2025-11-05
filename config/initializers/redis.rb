$redis = Redis.new(
  host: ENV.fetch('REDIS_HOST', 'redis'),  # use the service name in docker-compose
  port: ENV.fetch('REDIS_PORT', 6379)
)
