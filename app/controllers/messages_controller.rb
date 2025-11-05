class MessagesController < ApplicationController
  before_action :set_chat

  def index
    render json: @chat.messages
  end

  def create
    message_number = @chat.next_message_number
    CreateMessageJob.perform_async(
      @chat.id,
      message_number,
      message_params.to_unsafe_h.as_json
    )

    render json: { message_number: message_number, content: message_params[:content] }, status: :accepted
  end


  def search
    chat = Chat.find_by(number: params[:chat_number], clientapp: @clientapp)

    results = Message.__elasticsearch__.search(
      {
        query: {
          bool: {
            must: [
              { match: { content: params[:q] } }
            ],
            filter: [
              { term: { chat_id: chat.id } }
            ]
          }
        }
      }
    )

    render json: results.records
  end

  private

  def set_chat
    clientapp = Clientapp.find_by!(token: params[:clientapp_token])
    @chat = clientapp.chats.find_by!(number: params[:chat_number])
  end

  def message_params
    params.require(:message).permit(:content)
  end
end
