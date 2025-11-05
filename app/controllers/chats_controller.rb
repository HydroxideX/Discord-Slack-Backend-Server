class ChatsController < ApplicationController
  before_action :set_app

  def index
    render json: @clientapp.chats
  end

  def create
    chat_number = @clientapp.next_chat_number
    CreateChatJob.perform_async(
      @clientapp.id,
      chat_number
    )

    render json: { chat_number: chat_number, status: 'queued' }, status: :accepted
  end


  private

  def set_app
    @clientapp = Clientapp.find_by!(token: params[:clientapp_token])
  end
end
