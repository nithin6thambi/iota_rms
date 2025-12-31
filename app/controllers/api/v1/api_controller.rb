class Api::V1::ApiController < ActionController::API
  before_action :authenticate_api!

  private

  def authenticate_api!
    header = request.headers["Authorization"]
    token  = header&.split(" ")&.last
    decoded = JwtService.decode(token)

    if decoded
      @current_user = User.find(decoded[:user_id])
    else
      render json: { error: "Unauthorized" }, status: :unauthorized
    end
  end
end
