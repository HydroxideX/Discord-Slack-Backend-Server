class Clientapp < ApplicationRecord
  has_many :chats, dependent: :destroy

  before_create :generate_token

  validates :name, presence: true
  validates :token, uniqueness: true


  def next_chat_number
    $redis.incr("chats:#{token}:counter")
  end


  private

  def generate_token
    self.token = SecureRandom.hex(10)
  end


end
