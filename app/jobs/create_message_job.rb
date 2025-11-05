class CreateMessageJob
  include Sidekiq::Job

    def perform(chat_id, message_number, message_params)
    chat = Chat.find(chat_id)
    message = chat.messages.create!(number: message_number, **message_params.symbolize_keys)
    message.__elasticsearch__.index_document
    chat.update_column(:messages_count, chat.messages_count.to_i + 1)
    end

end
