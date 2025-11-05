class Chat < ApplicationRecord
  belongs_to :clientapp, counter_cache: true
  has_many :messages, dependent: :destroy

  validates :number, uniqueness: { scope: :clientapp_id }

  def next_message_number
    $redis.incr("messages:#{id}:counter")
  end
  private
end
