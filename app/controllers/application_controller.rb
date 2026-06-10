class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  rescue_from ActionController::BadRequest, with: :bad_request

  private

  def bad_request(error)
    render json: { error: error.message }, status: :bad_request
  end
end
