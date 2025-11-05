class Message < ApplicationRecord
  belongs_to :chat, counter_cache: true

  validates :content, presence: true

  include Elasticsearch::Model
  include Elasticsearch::Model::Callbacks

  # Elasticsearch mapping
  settings index: { number_of_shards: 1 } do
    mappings dynamic: false do
      indexes :content, type: :text, analyzer: :standard
      indexes :chat_id, type: :integer
      indexes :number, type: :integer
    end
  end

  def next_message_number
    $redis.incr("messages:#{id}:counter")
  end

end
