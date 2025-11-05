class ClientappsController < ApplicationController
  def index
    render json: Clientapp.all
  end

  def show
    clientapp = Clientapp.find_by!(token: params[:token])
    render json: clientapp
  end

  def create
    clientapp = Clientapp.new(clientapp_params)
    if clientapp.save
      render json: { name: clientapp.name, token: clientapp.token }, status: :created
    else
      render json: { errors: clientapp.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def clientapp_params
    params.require(:clientapp).permit(:name)
  end
end
