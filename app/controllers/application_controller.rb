class ApplicationController < ActionController::Base
  include JsonWebToken
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  rescue_from JWT::VerificationError, with: :invalid_token
  rescue_from JWT::DecodeError, with: :decode_error

  private

  def authenticate
    authorization_header = request.headers['Authorization']
    token = authorization_header.split(" ").last if authorization_header
    decoded_token = jwt_decode(token)
    @current_user = User.find(decoded_token[:data][0]["user_id"])
  end

  def invalid_token
    render json: { invalid_token: 'invalid token' }
  end

  def decode_errorauthenticate
    render json: { decode_error: 'decode error' }
  end
end
