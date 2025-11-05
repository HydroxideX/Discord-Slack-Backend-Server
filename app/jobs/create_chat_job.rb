class CreateChatJob
  include Sidekiq::Job

    def perform(clientapp_id, chat_number)
    clientapp = Clientapp.find(clientapp_id)
    clientapp.chats.create!(number: chat_number)
    clientapp.update_column(:chats_count, clientapp.chats_count.to_i + 1)
    end

end
